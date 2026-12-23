module top(output int o);
  shortreal t;
  assign o = $bits(t);
endmodule
