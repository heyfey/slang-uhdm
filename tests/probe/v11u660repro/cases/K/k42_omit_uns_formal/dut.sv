module top(output logic [31:0] y);
  function automatic int f(input int a, input int unsigned b = 2);
    return a - b;
  endfunction
  assign y = f(1);
endmodule
