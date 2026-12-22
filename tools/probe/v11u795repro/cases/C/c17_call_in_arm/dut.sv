module top(output int o);
  function automatic int inner(int j);
    return 9;
  endfunction
  function automatic int pick(int k);
    if (k > 1) return inner(k);
    return 6;
  endfunction
  assign o = pick(2);
endmodule
