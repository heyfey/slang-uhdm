class C;
  typedef logic [7:0] t0;
endclass
typedef C::t0 t1;
module top(input logic x, output logic signed [31:0] n, output logic w);
  logic [$bits(t1)-1:0] r;
  assign n = $bits(r);
  assign w = x;
endmodule
