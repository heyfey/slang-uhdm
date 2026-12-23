module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  wire [31:0] w;
  assign w = f(, 5);
endmodule
