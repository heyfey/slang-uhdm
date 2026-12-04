module top(output int o);
  function automatic int f(); int label; label = 2; return label; endfunction
  other u(.q());
  assign o = f();
endmodule
