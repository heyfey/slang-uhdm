module top(output int o);
  function automatic int pick(int k);
    k++;
    if (k > 1) return 7;
    return 6;
  endfunction
  assign o = pick(1);
endmodule
