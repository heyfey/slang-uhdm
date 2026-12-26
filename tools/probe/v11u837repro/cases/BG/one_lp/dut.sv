typedef bit t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  localparam int N = $bits(t0);
  assign n = N;
  assign w = x;
endmodule
