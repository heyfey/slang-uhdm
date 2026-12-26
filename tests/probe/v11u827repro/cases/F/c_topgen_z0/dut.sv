package fp;
  typedef logic [1:0] t2_t;
  typedef enum logic [1:0] {EA, EB, EC} e_t;
  parameter logic [1:0] PZ = '0;
endpackage
module leaf #(parameter int W = 2, parameter logic [W-1:0] RV = '0) (input logic clk_i, output logic [7:0] q_o);
  always_ff @(posedge clk_i) q_o <= 8'(RV);
endmodule
module m1 #(parameter int W = 2, parameter logic [W-1:0] RV = '0) (input logic clk_i, output logic [7:0] q_o);
  leaf #(.W(W), .RV(RV)) u_leaf (.clk_i, .q_o);
endmodule
module dut (input logic clk_i, output logic [7:0] q_o);
  for (genvar i = 0; i < 3; i++) begin : g_t logic [7:0] q; m1 #(.W(2), .RV('0)) u_m1 (.clk_i, .q_o(q)); end assign q_o = g_t[1].q;
endmodule
