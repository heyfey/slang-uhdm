module top(output int o);
  function automatic int f();
    return 5;
  endfunction
  assign o = f();
endmodule
