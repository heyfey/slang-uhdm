module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3, int c = 7);
    return a + b * c;
  endfunction
  assign o = f(1, 2);
endmodule
