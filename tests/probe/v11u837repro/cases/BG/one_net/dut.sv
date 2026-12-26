typedef bit t0;
module top(input logic x, output logic signed [31:0] n, output logic w);
  wire [31:0] nw = $bits(t0);
  assign n = nw;
  assign w = x;
endmodule
