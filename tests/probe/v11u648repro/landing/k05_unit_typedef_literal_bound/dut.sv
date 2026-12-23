typedef logic [1:0] ut;
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  ut [3:0] v;
  assign v = a;
  assign b = v;
endmodule
