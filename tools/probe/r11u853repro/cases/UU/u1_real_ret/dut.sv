module top;
  function automatic real f();
    return '1;
  endfunction
  real a;
  initial a = f();
endmodule
