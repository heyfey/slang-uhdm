module top(output int y);
  function int f(input int n);
    int acc;
    for (int i = 0; i < n; i++) acc = acc + 2;
    return acc;
  endfunction
  assign y = f(3);
endmodule
