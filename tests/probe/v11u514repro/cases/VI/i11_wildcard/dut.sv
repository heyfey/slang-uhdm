module inner(output o, input i);
  assign o = i;
endmodule
module top;
  logic o, i;
  inner u_a (.*), u_b (.o(), .i(i));
endmodule
