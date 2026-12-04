// typedef-typed $unit variable
typedef logic [3:0] T;
T x;
module top;
  initial begin x = 4'd3; $display(x); end
endmodule
