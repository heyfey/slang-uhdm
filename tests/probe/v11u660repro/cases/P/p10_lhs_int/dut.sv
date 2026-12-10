module top(output int y);
  function automatic int f(input int a, input int b);
    return a - b;
  endfunction
  assign y = f(1, 3);
endmodule
