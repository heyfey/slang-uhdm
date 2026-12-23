module top(output logic [31:0] o);
  function automatic int f(int a, int b = 'd4);
    return a + b;
  endfunction
  assign o = f(1);
endmodule
