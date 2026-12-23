module top(output logic [31:0] y);
  typedef int i_t;
  function automatic i_t f(input int a, input int b);
    return a - b;
  endfunction
  assign y = f(1, 3);
endmodule
