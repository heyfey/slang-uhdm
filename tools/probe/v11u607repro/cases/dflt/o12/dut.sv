module sub(input int a, output int y);
  assign y = a;
endmodule
module top(input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  sub u(.a(g(i)), .y(y));
endmodule
