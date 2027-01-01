module m #(parameter N = 2) (input wire [3:0] a [N], output [3:0] o);
  assign o = a[0];
endmodule
