module top(output int o);
  function automatic int pick(int k);
    int r;
    r = 6;
    if (k > 1) r += 4;
    return r;
  endfunction
  assign o = pick(2);
endmodule
