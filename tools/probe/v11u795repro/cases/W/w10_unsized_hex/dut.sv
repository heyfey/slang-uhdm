module top(output int o);
  function automatic int pick(int k);
    if (k > 1) return 'hF;
    return 'h5;
  endfunction
  assign o = pick(2);
endmodule
