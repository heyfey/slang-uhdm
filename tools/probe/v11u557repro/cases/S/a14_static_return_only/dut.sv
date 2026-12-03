module top(output int y);
  function int f(input int n);
    return n + 1;
  endfunction
  function int g(input int n);
    int unsigned q;
    q = f(n);
    return q;
  endfunction
  assign y = g(6);
endmodule
