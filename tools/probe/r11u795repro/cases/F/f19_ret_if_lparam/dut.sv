module top(output int o);
  function automatic int f(int n);
    if (n > 1) return 7;
    return 5;
  endfunction
  localparam int L = f(2);
  assign o = L;
endmodule
