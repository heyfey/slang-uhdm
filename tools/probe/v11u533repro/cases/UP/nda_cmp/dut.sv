module top(output wire [39:0] o1, output wire o2, input wire [39:0] x);
  localparam R = 'h80000000;
  wire [39:0] n = R;
  assign o1 = R + 1;
  assign o2 = (x == R);
  wire [39:0] m;
  assign m = R;
endmodule
