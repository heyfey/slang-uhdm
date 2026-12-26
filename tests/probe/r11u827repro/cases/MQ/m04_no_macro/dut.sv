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
  sfsm_flop u_state_regs (.clk_i(clk_i), .rst_ni(rst_ni), .state_i(d), .state_o(q));
endmodule
