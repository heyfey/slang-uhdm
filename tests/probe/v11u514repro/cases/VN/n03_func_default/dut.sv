module top;
  function automatic real f(real x = 1_0.25);
    return x;
  endfunction
  real v;
  initial v = f();
endmodule
