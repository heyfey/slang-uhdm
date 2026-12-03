module top(output int y);
  function int cnt(input int n);
    int c;
    c = c + n;
    return c;
  endfunction
  assign y = cnt(1);
endmodule
