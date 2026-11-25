module top(output int o);
  function automatic int d(int a, int b);
    return (a > b) ? a - b : b - a;
  endfunction
  localparam A = d(5, 2);
  assign o = A;
endmodule
