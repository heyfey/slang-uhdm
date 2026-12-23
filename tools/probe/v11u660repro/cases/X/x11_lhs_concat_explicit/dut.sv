module top(output logic [15:0] y, output logic [15:0] z);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign {y, z} = f(1, 2);
endmodule
