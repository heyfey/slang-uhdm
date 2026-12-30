module top(input int x, output int z);
  function automatic int f(int a);
    return a matches 5 ? 0 : 2;
  endfunction
  assign z = f(x);
endmodule
