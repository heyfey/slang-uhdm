`define SFSM(__name, __d, __q, __clk, __rst_n) \
  sfsm_flop __name (           \
    .clk_i   ( __clk   ),      \
    .rst_ni  ( __rst_n ),      \
    .state_i ( __d     ),      \
    .state_o ( __q     )       \
  );
`define WRAP(__n, __d, __q) `SFSM(__n, __d, __q, clk_i, rst_ni)

module sfsm_flop (
  input  logic       clk_i,
  input  logic       rst_ni,
  input  logic [1:0] state_i,
  output logic [1:0] state_o
);
  always_ff @(posedge clk_i or negedge rst_ni)
    if (!rst_ni) state_o <= '0;
    else state_o <= state_i;
endmodule

module dut (input logic clk_i, input logic rst_ni, input logic [1:0] d, output logic [1:0] q);
  `WRAP(u_state_regs, d, q)
endmodule
