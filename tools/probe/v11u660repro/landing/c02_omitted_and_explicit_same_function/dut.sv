module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  logic [31:0] x, y;
  assign x = f(2);
  assign y = f(2, 5);
  assign o = x ^ y;
endmodule
