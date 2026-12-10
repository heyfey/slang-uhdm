module top(output logic [31:0] y);
  function automatic int f(input int a, input int b = 32'd2);
    return b;
  endfunction
  assign y = f(1);
endmodule
