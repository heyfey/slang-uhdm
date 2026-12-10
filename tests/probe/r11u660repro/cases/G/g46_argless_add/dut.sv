module top(output int o);
  function automatic int f(); return 1 + 3; endfunction
  assign o = f();
endmodule
