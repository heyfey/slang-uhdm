module top(output logic [31:0] y);
  function automatic int f(input int a, input int b);
    return b ** a;
  endfunction
  assign y = f(1, 3);
endmodule
