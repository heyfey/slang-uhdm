module inner(output o, input i);
  assign o = i;
endmodule
module top;
  logic a, b, y, z;
  inner u_in (y, a), u_jn (z, b);
endmodule
