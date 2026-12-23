module top(output int o);
  function automatic int f(int n);
    if (n) return 7;
    return 5;
  endfunction
  assign o = f(32'hffff_ffff);
endmodule
