# Rock Paper Scissors | Digital Logic Design

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue?style=for-the-badge&logo=verilog&logoColor=white" />
  <img src="https://img.shields.io/badge/Designed%20With-CircuitVerse-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Domain-Digital%20Electronics-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Design-Logic%20Gates-green?style=for-the-badge" />
</p>

A two-player Rock Paper Scissors game designed using digital logic gates in **CircuitVerse** and implemented using **Verilog HDL**.

This project demonstrates how a traditional game can be implemented as a digital system using combinational logic, sequential circuits, flip-flops, counters and logic gates.

## Project Overview

The game allows two players to select Rock, Paper or Scissors. Their choices are stored internally and remain hidden until both players press GO. A referee circuit evaluates the selections, determines the winner and updates the respective scores.

## Features

- **Two-Player System:** Separate inputs for both players.
- **Choice Storage:** Stores player selections using sequential logic.
- **Hidden Selection:** Keeps choices hidden until the GO signal.
- **Winner Detection:** Determines the winner using combinational logic.
- **Draw Detection:** Identifies when both players select the same option.
- **Score Tracking:** Maintains individual player scores.
- **Reset Function:** Clears scores and resets the game.
- **Play Again:** Starts another round without clearing the scores.

## Circuit Architecture

The project consists of four main modules:

### 1. Player Box
- Accepts Rock, Paper and Scissors inputs.
- Stores the selected choice using flip-flops.
- Keeps the selection hidden until GO is pressed.
- Reveals the stored choice after confirmation.

### 2. Referee
- Compares both players' selections.
- Determines whether Player A wins, Player B wins or the round is a draw.
- Uses AND and OR gate combinations for winner detection.

### 3. Score Counter
- Receives the winner signal.
- Updates the corresponding player's score.
- Supports score reset functionality.

### 4. Main Circuit
- Connects both Player Boxes, the Referee and Score Counters.
- Handles GO, RESET and PLAY AGAIN controls.
- Integrates the complete game system.

## Technologies Used

- CircuitVerse
- Verilog HDL
- Digital Logic Design
- Sequential and Combinational Circuits

## Repository Structure

```text
rock-paper-scissors-logic-gates/
│
├── CircuitVerse/
│   └── rock_paper_scissors.cv
│
├── Verilog/
│   └── rock_paper_scissors.v
│
├── Images/
│   ├── Main.png
│   ├── Player_Box.png
│   ├── Referee.png
│   └── Score.png
│
└── README.md
```

## Game Logic

The winning conditions follow the standard Rock Paper Scissors rules:

| Player A | Player B | Result |
|---|---|---|
| Rock | Scissors | A Wins |
| Rock | Paper | B Wins |
| Paper | Rock | A Wins |
| Paper | Scissors | B Wins |
| Scissors | Paper | A Wins |
| Scissors | Rock | B Wins |
| Same Choice | Same Choice | Draw |

## Verilog Implementation

The Verilog implementation is organised into four modules:

- `player_box`
- `referee`
- `score_counter`
- `rock_paper_scissors`

The top-level module integrates the individual modules into a complete game system.

## Learning Outcomes

Through this project, I explored:

- Practical implementation of Boolean logic.
- Combinational circuit design.
- Sequential circuit design.
- Data storage using flip-flops.
- Logic-based decision-making systems.
- Modular hardware design using Verilog HDL.
- Converting a logic-gate design into an HDL implementation.

## Project Objective

The objective of this project is to understand how digital systems can be designed from fundamental logic gates and translated into a hardware description language.

---
**Created by Atharv Rajpoot**

[![GitHub](https://img.shields.io/badge/GitHub-atharv--rajpoot-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/atharv-rajpoot)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/atharv-rajpoot/)


*Learning, experimenting, and building one project at a time.*

*Built with curiosity, consistency, and a little bit of code.*

