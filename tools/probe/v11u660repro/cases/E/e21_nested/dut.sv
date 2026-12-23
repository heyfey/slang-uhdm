module top(output logic [31:0] y);
  function automatic int g(input int x); return x * 2; endfunction
  function automatic int f(input int a, input int b);
    return g(a) + b;
  endfunction
  assign y = f(1, 3);
endmodule
