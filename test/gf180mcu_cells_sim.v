`timescale 1ns / 1ps

// ITESO
// Cuauhtemoc Aguilera
// =================================================
// GF180MCU NAND2 simulation model
// =================================================
module gf180mcu_fd_sc_mcu7t5v0__nand2_1 (
    input  A1,
    input  A2,
    output ZN
);

    assign #0.07 ZN = ~(A1 & A2);

endmodule


// =================================================
// GF180MCU inverter simulation model
// =================================================
module gf180mcu_fd_sc_mcu7t5v0__inv_1 (
    input  I,
    output ZN
);

    assign #0.05 ZN = ~I;

endmodule
