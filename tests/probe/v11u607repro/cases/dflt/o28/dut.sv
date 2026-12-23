module top(input int i, output int y);
  typedef int unsigned my_t;
  function automatic int g(int p, my_t q = 3);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
