module a (i, o);
parameter W = 8;
input [W-1:0] i;
output [W-1:0] o;
assign o = i;
endmodule
module b (i, o);
input [3:0] i;
output [3:0] o;
generate
  if (0) begin : g
    a #(4) u (.i(i), .o(o));
  end
endgenerate
endmodule
