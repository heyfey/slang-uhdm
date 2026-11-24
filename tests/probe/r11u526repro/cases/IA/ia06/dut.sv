// gate primitive array (not a module): keeps its own path
module top(input [3:0] a, b, output [3:0] y);
  and g [3:0] (y, a, b);
endmodule
