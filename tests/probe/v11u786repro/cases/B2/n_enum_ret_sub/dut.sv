module m(output logic [31:0] o);
  typedef enum int {A = 0, B = 4, C = 6} e_t;
  function automatic int f(int a);
    int nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
