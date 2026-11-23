module inner(output o, input i);
  assign o = i;
endmodule
module top;
  logic a, b, y, z;
  inner u_a (y, a), u_b (.o(z), .i(b));
endmodule
