module top(output int o);
  parameter int P = 1;
  function automatic int f(int n);
    if (n > 1) return P;
    return 5;
  endfunction
  assign o = f(2);
endmodule
