module top(output int y, output int z);
  function automatic int cnt(input int n);
    int c;
    c = c + n;
    return c;
  endfunction
  assign y = cnt(1);
  assign z = cnt(2);
endmodule
