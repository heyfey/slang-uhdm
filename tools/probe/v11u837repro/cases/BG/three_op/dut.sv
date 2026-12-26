typedef bit t0;
typedef t0 t1;
typedef t1 t2;
module top(input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(t2) + 1;
  assign w = x;
endmodule
