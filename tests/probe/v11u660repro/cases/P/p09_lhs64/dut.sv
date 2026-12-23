module top(output logic [63:0] y);
  function automatic int f(input int a, input int b);
    return a - b;
  endfunction
  assign y = f(1, 3);
endmodule
