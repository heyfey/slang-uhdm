module top(output logic [31:0] y);
  assign y = f(1);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endmodule
