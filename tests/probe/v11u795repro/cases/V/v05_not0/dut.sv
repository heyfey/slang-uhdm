module top(output int o);
  function automatic int pick(int k);
    if (!k) return 7;
    return 5;
  endfunction
  assign o = pick(0);
endmodule
