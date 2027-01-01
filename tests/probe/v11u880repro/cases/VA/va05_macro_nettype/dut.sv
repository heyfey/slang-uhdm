`define NT wire
module m (input `NT [3:0] a [2], output [3:0] o);
  assign o = a[0];
endmodule
