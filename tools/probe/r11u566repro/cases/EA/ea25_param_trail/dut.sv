module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  localparam int P = f(5, );
  int x = P;
endmodule
