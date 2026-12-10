module top(output logic [31:0] y);
  function automatic int f(input int a, input int b);
    return a + b;
  endfunction
  assign y = f(32'sd7, 2);
endmodule
