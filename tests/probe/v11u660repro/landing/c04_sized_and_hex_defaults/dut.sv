module top(output logic [31:0] o);
  function automatic int f(int a, int b = 8'd5);
    return a * b;
  endfunction
  function automatic int g(int a, int b = 'h10);
    return a | b;
  endfunction
  logic [31:0] x, y;
  assign x = f(1);
  assign y = g(2);
  assign o = x + y;
endmodule
