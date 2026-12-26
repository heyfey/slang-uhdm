module leaf #(
  parameter int           W  = 1,
  parameter logic [W-1:0] RV = 0
) (
  input  logic       clk_i,
  output logic [7:0] q_o
);
  always_ff @(posedge clk_i) q_o <= 8'(RV);
endmodule

module mid #(
  parameter int           W  = 1,
  parameter logic [W-1:0] RV = 1
) (
  input  logic       clk_i,
  output logic [7:0] q_o
);
  leaf #(.W(W), .RV(RV)) u_leaf (.clk_i, .q_o);
endmodule

module dut (input logic clk_i, output logic [7:0] q_o);
  mid #(.W(2)) u_mid (.clk_i, .q_o);
  defparam u_mid.RV = '0;
endmodule
