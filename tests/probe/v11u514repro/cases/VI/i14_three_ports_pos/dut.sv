module inner(output o, input i, input j);
  assign o = i & j;
endmodule
module top;
  logic a, b, c, d, y, z;
  inner u_a (y, a, b), u_b (z, c, d);
endmodule
