function automatic int f(int a, int b = 3);
  return a + b;
endfunction
module top(output logic [31:0] o);
  assign o = f(2);
endmodule
