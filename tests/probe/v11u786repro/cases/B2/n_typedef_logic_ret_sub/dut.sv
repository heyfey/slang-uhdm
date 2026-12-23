module m(output logic [31:0] o);
  typedef logic [15:0] w_t;
  function automatic w_t f(int a);
    w_t nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
