module top;
  function automatic real f();
    return 'z;
  endfunction
  real a;
  initial a = f();
endmodule
