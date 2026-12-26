typedef bit t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  assign n = $bits(t0);
  assign w = x;
endmodule
