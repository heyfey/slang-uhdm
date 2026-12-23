module top(output bit y);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y = f(1);
endmodule
