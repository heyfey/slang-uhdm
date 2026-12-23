module top(input int i, output int y);
  function automatic int g(int a = 1, int b = 2, int c = 3);
    return a + b + c;
  endfunction
  assign y = g(i, , 3);
endmodule
