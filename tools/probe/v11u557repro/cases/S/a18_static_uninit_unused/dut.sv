module top(output int y);
  function int cnt(input int n);
    int c;
    int d;
    d = n + 1;
    return d;
  endfunction
  assign y = cnt(1);
endmodule
