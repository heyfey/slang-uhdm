module sub(output int o);
  function automatic int f(int n);
    if (n > 1) return 7;
    return 5;
  endfunction
  assign o = f(2);
endmodule
module top(output int a, output int b);
  sub u0(.o(a));
  sub u1(.o(b));
endmodule
