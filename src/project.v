
/*
 * Ring Oscillator - GF180MCU
 * Tiny Tapeout
 * SPDX-License-Identifier: Apache-2.0
 *
 * Physical implementation:
 *   1 x gf180mcu_fd_sc_mcu7t5v0__nand2_1
 *   N-1 x gf180mcu_fd_sc_mcu7t5v0__inv_1
 *
 * N must be odd and N >= 3.
 */

`default_nettype none


// ============================================================
// PARAMETRIZABLE RING OSCILLATOR
// Direct instantiation of GF180MCU standard cells
// ============================================================
// Change the N parameter in the Ring_Oscillator_NOT INSTANCE
module Ring_Oscillator_NOT #(
    parameter integer N = 67
) (
    input  wire en,
    output wire RO_out
);

    // Internal ring nodes
     (* keep = "true" *)
    wire [N-1:0] RO_w;

    // --------------------------------------------------------
    // Stage 0: Physical NAND2 cell
    // --------------------------------------------------------

    (* keep = "true" *)
    gf180mcu_fd_sc_mcu7t5v0__nand2_1 u_nand_enable (
        .A1 (RO_w[N-1]),
        .A2 (en),
        .ZN (RO_w[0])
    );

    // --------------------------------------------------------
    // Stages 1 to N-1: Physical inverter cells
    // --------------------------------------------------------

    genvar k;

    generate

        for (k = 1; k < N; k = k + 1) begin : GEN_RING

            (* keep = "true" *)
            gf180mcu_fd_sc_mcu7t5v0__inv_1 u_inv (
                .I  (RO_w[k-1]),
                .ZN (RO_w[k])
            );

        end

    endgenerate

    // --------------------------------------------------------
    // Ring oscillator output
    // --------------------------------------------------------

    assign RO_out = RO_w[N-1];

endmodule


// ============================================================
// TINY TAPEOUT SUPER TOP
// ============================================================

module tt_um_Ring_Oscillator_NOT (

    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,

    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,

    input  wire ena,
    input  wire clk,
    input  wire rst_n

);

    // --------------------------------------------------------
    // Unused bidirectional IOs
    // --------------------------------------------------------

    assign uio_oe  = 8'b00000000;
    assign uio_out = 8'b00000000;

    // --------------------------------------------------------
    // Ring oscillator
    // Change N to experiment with different stage counts.
    // --------------------------------------------------------

    Ring_Oscillator_NOT #(
        .N(67)
    ) RO_NOT_ins (

        .en     (ui_in[0]),
        .RO_out (uo_out[0])

    );

    // --------------------------------------------------------
    // Unused outputs
    // --------------------------------------------------------

    assign uo_out[7:1] = 7'b0000000;

    // --------------------------------------------------------
    // Unused inputs
    // --------------------------------------------------------

    wire _unused = &{
        ui_in[7:1],
        uio_in,
        ena,
        clk,
        rst_n,
        1'b0
    };

endmodule

