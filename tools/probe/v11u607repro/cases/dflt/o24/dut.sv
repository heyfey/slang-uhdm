module top(input real i, output real y);
  function automatic real g(real p, real q = 1.5);
    return p + q;
  endfunction
  assign y = g(i);
endmodule
