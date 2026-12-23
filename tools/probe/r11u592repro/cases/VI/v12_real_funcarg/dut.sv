module top (output logic [31:0] q);
  function automatic real f(real x);
    return x;
  endfunction
  real a;
  assign a = f(2);
  assign q = 0;
endmodule
