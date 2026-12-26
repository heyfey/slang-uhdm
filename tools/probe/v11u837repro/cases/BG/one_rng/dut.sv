typedef bit t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  logic [$bits(t0)-1:0] r;
  assign n = $bits(r);
  assign w = x;
endmodule
