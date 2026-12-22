module top(output real o);
  function automatic real pick(int k);
    if (k > 1) return 1.5;
    return 2.5;
  endfunction
  assign o = pick(2);
endmodule
