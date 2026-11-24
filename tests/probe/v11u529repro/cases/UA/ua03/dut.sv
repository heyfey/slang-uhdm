module top(output wire [39:0] s40, output wire signed [39:0] ss40, output wire [15:0] s16,
           output wire signed [15:0] ss16, output wire [39:0] o40, output wire [39:0] b40,
           output wire [39:0] sb40);
  assign s40 = 'sh80000000;
  assign ss40 = 'sh80000000;
  assign s16 = 'sh8000_8001;
  assign ss16 = 'shFFFF0001;
  assign o40 = 'so37777777777;
  assign b40 = 'b10000000000000000000000000000001;
  assign sb40 = 'sb10000000000000000000000000000001;
endmodule
