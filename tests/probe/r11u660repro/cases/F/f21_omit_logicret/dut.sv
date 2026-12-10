module top(output logic [31:0] o);
  function automatic logic [31:0] f(int a, int b = 2); return a + b; endfunction
  assign o = f(1);
endmodule
