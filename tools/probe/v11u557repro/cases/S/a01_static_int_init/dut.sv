module top(output int y);
  function int f(input int n);
    int k = 2;
    f = k + n;
  endfunction
  assign y = f(1);
endmodule
