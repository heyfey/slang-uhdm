module top(output int o);
  function automatic int pick(int k);
    if (k > 1) return 'd7;
    return 'd5;
  endfunction
  assign o = pick(2);
endmodule
