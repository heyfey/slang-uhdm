module top(output real y);
  function automatic real f(real x);
    localparam real R = 1.5;
    real t;
    t = x * R;
    return t;
  endfunction
  initial y = f(2.0);
endmodule
