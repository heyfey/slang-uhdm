module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  assign o = f('h3);
endmodule
