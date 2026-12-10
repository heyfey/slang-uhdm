module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 3 - 1);
    return a - b;
  endfunction
  assign y = f(1);
endmodule
