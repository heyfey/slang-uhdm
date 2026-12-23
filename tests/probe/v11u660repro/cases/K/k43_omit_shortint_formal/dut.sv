module top(output logic [31:0] y);
  function automatic int f(input int a, input shortint b = -2);
    return a + b;
  endfunction
  assign y = f(1);
endmodule
