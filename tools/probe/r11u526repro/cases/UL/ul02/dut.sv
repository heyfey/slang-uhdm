// unsized based literals without bit 31
module top(output [39:0] z, output signed [39:0] ws, output y1);
  assign z = 'h7FFFFFFF;
  wire signed [39:0] ww = 'sh7FFFFFFF;
  assign ws = ww;
  assign y1 = ('sh7FFFFFFF == 2147483647);
endmodule
