module top(output wire [39:0] o1, output wire [7:0] o2, output wire [39:0] o3, output wire [15:0] o4);
  localparam R = 'h80000000;
  localparam Q = 'h1F;
  assign o1 = R;
  assign o2 = R;
  assign o4 = Q;
  assign o3 = Q;
endmodule
