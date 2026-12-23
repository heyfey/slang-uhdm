module top(output logic [31:0] o);
  assign o = f(2);
  function int f(int a, int b = 3);
    f = a + b;
  endfunction
endmodule
