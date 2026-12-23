module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y[0] = f(1);
  assign y[31:1] = 0;
endmodule
