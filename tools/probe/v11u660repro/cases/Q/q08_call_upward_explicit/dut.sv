module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y = top.f(1, 2);
endmodule
