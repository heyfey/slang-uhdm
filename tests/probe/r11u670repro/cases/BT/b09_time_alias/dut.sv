module top(output int o);
  typedef time tt;
  tt t;
  assign o = $bits(t);
endmodule
