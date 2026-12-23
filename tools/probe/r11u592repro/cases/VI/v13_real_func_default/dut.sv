module top (output logic [31:0] q);
  function automatic real f(real x = 2);
    return x;
  endfunction
  real a;
  assign a = f();
  assign q = 0;
endmodule
