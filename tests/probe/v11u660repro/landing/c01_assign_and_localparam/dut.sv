module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  localparam int P = f(1);
  assign o = f(2) + P;
endmodule
