module top(output logic [31:0] y);
  function automatic int f(input int a, input int b);
    return a + b;
  endfunction
  localparam int L = 7;
  assign y = f(L, 2);
endmodule
