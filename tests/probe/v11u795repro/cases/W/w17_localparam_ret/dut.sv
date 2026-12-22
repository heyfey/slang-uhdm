module top(output int o);
  localparam int LQ = 11;
  function automatic int pick(int k);
    if (k > 1) return LQ;
    return 5;
  endfunction
  assign o = pick(2);
endmodule
