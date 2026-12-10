module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  logic [31:0] x, y;
  assign x = f(1) + 1;
  assign y = f(f(1));
  assign o = x - y;
endmodule
