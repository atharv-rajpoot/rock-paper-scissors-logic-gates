// Rock Paper Scissors
// CircuitVerse project conversion
// Synthesizable Verilog-2001
//
// Controls:
//   clk        : system clock
//   reset      : clears both scores and the current round
//   play_again : clears the current round but preserves scores
//   go         : commits both players' selections and reveals them
//
// Player selection inputs are treated as level signals. While a round is
// open, the most recently asserted selection is stored.

module player_box (
    input  wire       clk,
    input  wire       reset,
    input  wire       play_again,
    input  wire       go,
    input  wire       rock,
    input  wire       paper,
    input  wire       scissor,
    output reg  [1:0] choice_code,
    output wire       R,
    output wire       P,
    output wire       S
);
    reg revealed;

    // 00 = no selection, 01 = rock, 10 = paper, 11 = scissor
    always @(posedge clk) begin
        if (reset || play_again) begin
            choice_code <= 2'b00;
            revealed    <= 1'b0;
        end else begin
            if (!revealed) begin
                // Priority is Rock, then Paper, then Scissor if multiple
                // buttons are accidentally asserted at the same time.
                if (rock)
                    choice_code <= 2'b01;
                else if (paper)
                    choice_code <= 2'b10;
                else if (scissor)
                    choice_code <= 2'b11;
            end

            if (go)
                revealed <= 1'b1;
        end
    end

    // The selected hand remains hidden until GO.
    assign R = revealed && (choice_code == 2'b01);
    assign P = revealed && (choice_code == 2'b10);
    assign S = revealed && (choice_code == 2'b11);
endmodule


module referee (
    input  wire [1:0] A_choice,
    input  wire [1:0] B_choice,
    output reg        A_wins,
    output reg        draw,
    output reg        B_wins
);
    // Choice encoding: 01 = Rock, 10 = Paper, 11 = Scissor.
    always @(*) begin
        A_wins = 1'b0;
        draw   = 1'b0;
        B_wins = 1'b0;

        if ((A_choice != 2'b00) && (B_choice != 2'b00)) begin
            if (A_choice == B_choice) begin
                draw = 1'b1;
            end else if (
                ((A_choice == 2'b01) && (B_choice == 2'b11)) || // Rock beats Scissor
                ((A_choice == 2'b10) && (B_choice == 2'b01)) || // Paper beats Rock
                ((A_choice == 2'b11) && (B_choice == 2'b10))    // Scissor beats Paper
            ) begin
                A_wins = 1'b1;
            end else begin
                B_wins = 1'b1;
            end
        end
    end
endmodule


module score_counter (
    input  wire      clk,
    input  wire      reset,
    input  wire      point,
    output reg [3:0] score
);
    always @(posedge clk) begin
        if (reset)
            score <= 4'd0;
        else if (point)
            score <= score + 1'b1;
    end
endmodule


module rock_paper_scissors (
    input  wire       clk,
    input  wire       reset,
    input  wire       play_again,
    input  wire       go,

    input  wire       AR,
    input  wire       AP,
    input  wire       AS,

    input  wire       BR,
    input  wire       BP,
    input  wire       BS,

    output wire       A_R,
    output wire       A_P,
    output wire       A_S,

    output wire       B_R,
    output wire       B_P,
    output wire       B_S,

    output wire       A_wins,
    output wire       draw,
    output wire       B_wins,

    output wire [3:0] A_score,
    output wire [3:0] B_score
);
    reg go_d;
    wire go_pulse;

    wire [1:0] A_choice;
    wire [1:0] B_choice;

    // Convert the GO button level into a one-clock pulse.
    always @(posedge clk) begin
        if (reset || play_again)
            go_d <= 1'b0;
        else
            go_d <= go;
    end

    assign go_pulse = go && !go_d;

    player_box player_A (
        .clk(clk),
        .reset(reset),
        .play_again(play_again),
        .go(go_pulse),
        .rock(AR),
        .paper(AP),
        .scissor(AS),
        .choice_code(A_choice),
        .R(A_R),
        .P(A_P),
        .S(A_S)
    );

    player_box player_B (
        .clk(clk),
        .reset(reset),
        .play_again(play_again),
        .go(go_pulse),
        .rock(BR),
        .paper(BP),
        .scissor(BS),
        .choice_code(B_choice),
        .R(B_R),
        .P(B_P),
        .S(B_S)
    );

    referee game_referee (
        .A_choice(A_choice),
        .B_choice(B_choice),
        .A_wins(A_wins),
        .draw(draw),
        .B_wins(B_wins)
    );

    // A point is awarded only once, on the GO event, and only if both
    // players have made a valid selection.
    score_counter score_A (
        .clk(clk),
        .reset(reset),
        .point(go_pulse && (A_choice != 2'b00) &&
               (B_choice != 2'b00) && A_wins),
        .score(A_score)
    );

    score_counter score_B (
        .clk(clk),
        .reset(reset),
        .point(go_pulse && (A_choice != 2'b00) &&
               (B_choice != 2'b00) && B_wins),
        .score(B_score)
    );
endmodule
