module top;
  real r;
  function automatic real f(real a); return a; endfunction
  initial r = f(2.5);
endmodule
