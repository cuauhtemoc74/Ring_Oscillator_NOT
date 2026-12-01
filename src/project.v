/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_Ring_Oscillator_NOT (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

// wire    RO_out_w;

// wire    enable_w;

  // All OUTPUT pins must be assigned. If not used, assign to 0.
  // assign uo_out  = ui_in + uio_in;  // Example: ou_out is the sum of ui_in and uio_in
    
// Super Top Bidirectional Controls as outputs
  assign uio_oe  = 8'b1111_1111;

// Super Top Bidirectional outputs to cero
     assign uio_out = 8'b0000_0000;
	
// Super Top Bidirectional Inputs 
     //assign uio_in = 8'b0000_0000;

// All INPUT pins must be "USED" in the Top model. If not used in the design, just used in the code;
	
  // List all UNUSED INPUTS to prevent warnings
	wire _unused = &{ui_in [7:1], uio_in[7:0], ena, clk, rst_n, 1'b0};

	
    Ring_Oscillator_NOT #(.N(3) ) RO_NOT_ins (.en(ui_in [0]), .RO_out(uo_out [0]) );
        

	// Super Top Not Used Inputs
    // assign ui_in [7:1] = 7'b0000_000;

    // Super Top Not Used Outputs
    assign uo_out [7:1] = 7'b0000_000;
    
endmodule
    
// `timescale 1ns/1ps

`default_nettype none

// ============================================================
// GF180 MCU Ring Oscillator
//
// - Parametrizable mediante N
// - N debe ser impar
// - Utiliza Primitivas: NOT and NAND
// - Incluye directivas KEEP para Yosys
// - Incluye enable para arrancar/detener la oscilación
//
// ============================================================


// ------------------------------------------------------------
// Wrapper del inversor
//
// La jerarquia ayuda a impedir optimizaciones NO deseadas.
// ------------------------------------------------------------



// ------------------------------------------------------------
// Ring Oscillator
// ------------------------------------------------------------
(* keep_hierarchy = "yes" *)
	module Ring_Oscillator_NOT #( parameter integer N = 3) (
    input  wire en,
    output wire RO_out
);

    // --------------------------------------------------------
    // N debe ser impar
    // --------------------------------------------------------

    // --------------------------------------------------------
    // Nodos internos preservados
    // --------------------------------------------------------
    (* keep = "true" *)
    wire [N-1:0] RO_w;

    // --------------------------------------------------------
    // Primera Etapa
    //
    // NAND usada como inversor con gate de habilitación
    // --------------------------------------------------------
    (* keep = "true" *)
    //nand nan2_enable_i ( RO_w[0], RO_w[N-1], en   );
	My_NAND My_NAND_i (.y_out(RO_w[0]), .a_in(RO_w[N-1]), .b_in(en) );
    // --------------------------------------------------------
    // Cadena de inversores
    // --------------------------------------------------------
    genvar k;

    generate
        for (k = 1; k < N; k = k + 1) begin : GEN_RING

            (* keep = "true" *)
            Tech_Not i_stage (
                .Tech_Not_in(RO_w[k-1]),
                .Tech_Not_out(RO_w[k])
            );

        end
    endgenerate

    // --------------------------------------------------------
    // Salida del oscilador
    // --------------------------------------------------------
    assign RO_out = RO_w[N-1];

endmodule

(* keep_hierarchy = "yes" *)
module Tech_Not (
    input  wire Tech_Not_in,
    output wire Tech_Not_out
);

    (* keep = "true" *)
    My_NOT not_i (  .y_out(Tech_Not_out), .a_in(Tech_Not_in)  );

endmodule



module My_NOT (
input wire a_in,
output wire y_out
);


assign y_out = ~ a_in;

//not not_i (y_out, a_in); 

endmodule



module My_NAND (
input wire a_in,
input wire b_in,
output wire y_out
);

    assign y_out = ~ (a_in & b_in);

    //nand nand_i (y_out, a_in, b_in); 

endmodule
    

