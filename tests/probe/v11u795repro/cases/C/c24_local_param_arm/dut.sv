module top(output int o);
  localparam int P = 4;
  function automatic int pick(int k);
    int r;
    if (k > 1) r = P;
    else r = 6;
    return r;
  endfunction
  assign o = pick(2);
endmodule
