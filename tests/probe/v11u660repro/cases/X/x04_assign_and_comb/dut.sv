module top(output logic [31:0] y, output logic [31:0] z);
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
  assign y = f(1);
  always_comb z = f(1);
endmodule
