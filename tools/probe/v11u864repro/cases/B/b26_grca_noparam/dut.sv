module m #(parameter W) (input [W-1:0] a, output [W-1:0] o, output [W-1:0] q);
  assign q = ~a;
  generate
    genvar i;
    for (i = 0; i < W; i++) begin: g end
    assign o = a;
  endgenerate
endmodule
module a (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module top;
wire [3:0] i, o;
a #(4) u (.i(i), .o(o));
endmodule
