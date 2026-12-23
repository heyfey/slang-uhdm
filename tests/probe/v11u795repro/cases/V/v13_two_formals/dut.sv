module top(output int o);
  function automatic int pick(int a, int b);
    if (a > b) return 7;
    return 5;
  endfunction
  assign o = pick(3, 2);
endmodule
