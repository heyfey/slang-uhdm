module top(output int o);
  function automatic int pick(int k);
    pick = 4;
    if (k > 1) pick = 7;
  endfunction
  assign o = pick(2);
endmodule
