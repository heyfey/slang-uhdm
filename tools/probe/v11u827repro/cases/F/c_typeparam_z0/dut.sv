package fp;
  typedef logic [1:0] t2_t;
  typedef enum logic [1:0] {EA, EB, EC} e_t;
  parameter logic [1:0] PZ = '0;
endpackage
module leaf #(parameter type T = logic [1:0], parameter T RV = '0) (input logic clk_i, output logic [7:0] q_o);
  always_ff @(posedge clk_i) q_o <= 8'(RV);
endmodule
module m1 #(parameter type T = logic [1:0], parameter T RV = '0) (input logic clk_i, output logic [7:0] q_o);
  leaf #(.T(T), .RV(RV)) u_leaf (.clk_i, .q_o);
endmodule
module dut (input logic clk_i, output logic [7:0] q_o);
  m1 #(.T(logic [2:0]), .RV('0)) u_m1 (.clk_i, .q_o);
endmodule
