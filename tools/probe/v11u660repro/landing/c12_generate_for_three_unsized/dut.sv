module top(output logic [31:0] o [3]);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f('d2);
  end
endmodule
