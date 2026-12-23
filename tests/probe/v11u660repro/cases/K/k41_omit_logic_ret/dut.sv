module top(output logic [31:0] y);
  function automatic logic [31:0] f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y = f(1);
endmodule
