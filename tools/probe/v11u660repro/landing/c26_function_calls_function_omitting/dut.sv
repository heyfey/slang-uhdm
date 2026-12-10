module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  function automatic int g(int x);
    return f(x) * 2;
  endfunction
  assign o = g(2);
endmodule
