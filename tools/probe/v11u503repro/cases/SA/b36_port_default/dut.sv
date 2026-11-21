module child(input int i = 4'b1010, output int o);
  assign o = i;
endmodule
module top(output int o);
  child c(.o(o));
endmodule
