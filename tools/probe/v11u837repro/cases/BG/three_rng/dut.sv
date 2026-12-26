typedef bit t0;
typedef t0 t1;
typedef t1 t2;
module top(input logic x, output logic signed [31:0] n, output logic w);
  logic [$bits(t2)-1:0] r;
  assign n = $bits(r);
  assign w = x;
endmodule
