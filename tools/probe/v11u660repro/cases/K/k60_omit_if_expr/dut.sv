module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    if (a > 0) return a + b; else return a;
  endfunction
  assign y = f(1);
endmodule
