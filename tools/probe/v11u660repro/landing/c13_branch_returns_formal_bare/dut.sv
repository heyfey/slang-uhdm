module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    if (a > 0) return b;
    return a + b;
  endfunction
  assign o = f(2) + f(0);
endmodule
