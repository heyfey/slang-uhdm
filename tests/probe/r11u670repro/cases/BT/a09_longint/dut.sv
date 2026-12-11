module top(output int o);
  longint t;
  assign o = $bits(t);
endmodule
