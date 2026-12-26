class C;
  typedef logic [7:0] t0;
endclass
typedef C::t0 t1;
module top(input logic x, output logic signed [31:0] n, output logic w);
  localparam int N = $bits(t1);
  assign n = N;
  assign w = x;
endmodule
