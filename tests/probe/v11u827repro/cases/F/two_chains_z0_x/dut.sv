module leaf #(parameter int W = 2, parameter logic [W-1:0] RV = '1, parameter logic [W-1:0] RX = '1) (input logic clk_i, output logic [7:0] q_o);
  always_ff @(posedge clk_i) q_o <= 8'(RV) ^ 8'(RX);
endmodule
module m1 #(parameter int W = 2, parameter logic [W-1:0] RV = '1, parameter logic [W-1:0] RX = '1) (input logic clk_i, output logic [7:0] q_o);
  leaf #(.W(W), .RV(RV), .RX(RX)) u_leaf (.clk_i, .q_o);
endmodule
module dut (input logic clk_i, output logic [7:0] q_o, output logic [7:0] q2_o);
  m1 #(.W(2), .RV('0), .RX('x)) u_a (.clk_i, .q_o);
  m1 #(.W(3), .RV('x), .RX('0)) u_b (.clk_i, .q_o(q2_o));
endmodule
