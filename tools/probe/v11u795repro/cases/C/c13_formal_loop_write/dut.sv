module top(output int o);
  function automatic int pick(int k);
    for (int i = 0; i < 3; i++) k = k + 1;
    if (k > 2) return 7;
    return 6;
  endfunction
  assign o = pick(1);
endmodule
