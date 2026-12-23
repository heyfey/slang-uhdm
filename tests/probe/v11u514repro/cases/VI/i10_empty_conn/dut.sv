module inner(output o, input i);
  assign o = i;
endmodule
module top;
  inner u_a (), u_b ();
endmodule
