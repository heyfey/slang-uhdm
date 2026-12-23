module top(output int o);
  function automatic int pick(int k);
    int r;
    if (k > 1) r = 'h4;
    else r = 6;
    return r;
  endfunction
  assign o = pick(2);
endmodule
