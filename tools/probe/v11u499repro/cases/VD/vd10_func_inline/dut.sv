function automatic int g();
  enum {A, B} l;
  return $bits(l);
endfunction
module top (output int o);
  assign o = g();
endmodule
