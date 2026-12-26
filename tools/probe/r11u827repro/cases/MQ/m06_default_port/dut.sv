`define SFSM(__name, __d, __q, __clk, __rst_n) \
  sfsm_flop __name (           \
    .clk_i   ( __clk   ),      \
    .rst_ni  ( __rst_n ),      \
    .state_i ( __d     ),      \
    .state_o ( __q     )       \
  );

module sfsm_flop (
  input  logic       clk_i,
  input  logic       rst_ni,
  input  logic [1:0] state_i,
  output logic [1:0] state_o,
  input  logic [3:0] en_i = 4'hF
);
  always_ff @(posedge clk_i or negedge rst_ni)
    if (!rst_ni) state_o <= '0;
    else if (en_i[0]) state_o <= state_i;
endmodule

module dut (input logic clk_i, input logic rst_ni, input logic [1:0] d, output logic [1:0] q);
  `SFSM(u_state_regs, d, q, clk_i, rst_ni)
endmodule
