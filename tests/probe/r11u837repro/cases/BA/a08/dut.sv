typedef bit t0;
typedef t0 t;
module top(input logic x, output logic signed [31:0] n, output logic w);
  t v;
  assign n = $bits(v);
  assign w = x;
endmodule
