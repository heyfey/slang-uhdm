package p;
  typedef logic [1:0] t;
  typedef enum logic [1:0] {A, B} e;
endpackage
module dut #(parameter int N = 4) (
  input logic [7:0] a,
  output logic [7:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    p::e [3:0] x;
    assign x = a;
  end
  assign b = g[0].x;
endmodule
