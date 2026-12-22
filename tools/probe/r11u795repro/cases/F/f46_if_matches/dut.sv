module top(output int o);
  function automatic int f(int n);
    if (n matches 2) return 7;
    return 5;
  endfunction
  assign o = f(2);
endmodule
