module top(output logic [31:0] y [3]);
  function automatic int f(input int a, input int b = 'h2);
    return a + b;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = f(1);
  end
endmodule
