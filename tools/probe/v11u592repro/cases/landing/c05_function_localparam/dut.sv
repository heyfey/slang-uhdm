module top;
  function real f(input real a);
    localparam real K = 7;
    return a * K;
  endfunction
  real x;
  initial x = f(2.0);
endmodule
