// unsized based literals with bit 31 set, into 40-bit targets
module top(output [39:0] z, w, output signed [39:0] ws, output y1, y2);
  assign z = 'h80000000;
  assign w = 'd4294967295;
  wire signed [39:0] ww = 'sh80000000;
  assign ws = ww;
  assign y1 = ('shFFFFFFFF == -1);
  assign y2 = ('shFFFFFFFF < 0);
endmodule
