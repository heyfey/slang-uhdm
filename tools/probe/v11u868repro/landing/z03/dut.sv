module top(output logic [7:0] y);
  function automatic int f(input int a, input int b);
    return a + b;
  endfunction
  parameter int P = f(-3, 2 * 4);
  assign y = P;
endmodule
