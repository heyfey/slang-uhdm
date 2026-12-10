module top(output int o);
  function automatic int f(); return 5 - 3; endfunction
  assign o = f();
endmodule
