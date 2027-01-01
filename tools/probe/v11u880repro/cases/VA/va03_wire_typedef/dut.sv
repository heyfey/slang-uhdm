typedef logic [3:0] T;
module m (input wire T a [2], output [3:0] o);
  assign o = a[0];
endmodule
