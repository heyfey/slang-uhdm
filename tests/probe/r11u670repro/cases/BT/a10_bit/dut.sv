module top(output int o);
  bit t;
  assign o = $bits(t);
endmodule
