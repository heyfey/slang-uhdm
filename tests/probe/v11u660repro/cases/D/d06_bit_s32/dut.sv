module top(output logic [31:0] y);
  function automatic bit signed [31:0] f(input int a, input int b);
    return a - b;
  endfunction
  assign y = f(1, 3);
endmodule
