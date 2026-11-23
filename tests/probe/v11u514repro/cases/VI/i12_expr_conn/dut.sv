module inner(output o, input [1:0] i);
  assign o = ^i;
endmodule
module top;
  logic a, b, y, z;
  inner u_a (.o(y), .i({a, b})), u_b (.o(z), .i({b, a}));
endmodule
