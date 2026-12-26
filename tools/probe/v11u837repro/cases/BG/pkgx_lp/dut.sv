package pk;
  typedef logic [7:0] t0;
endpackage
typedef pk::t0 t1;
module top(input logic x, output logic signed [31:0] n, output logic w);
  localparam int N = $bits(t1);
  assign n = N;
  assign w = x;
endmodule
