module top(output int o);
  parameter int P = 2;
  function automatic int f(int n);
    if (n > P) return 7;
    return 5;
  endfunction
  assign o = f(3);
endmodule
