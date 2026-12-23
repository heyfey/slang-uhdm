module top(output logic [31:0] o);
  function automatic int f(int a = 2, int b = 3);
    return a + b;
  endfunction
  localparam int P = f();
  assign o = f() + P;
endmodule
