module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  localparam int A = f(1);
  localparam int B = A + f(2);
  assign o = B;
endmodule
