module top(output logic [31:0] y);
  function automatic int f(input int a = 1, input int b = 2);
    return a - b;
  endfunction
  assign y = f();
endmodule
