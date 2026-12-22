module m(output logic [31:0] o);
  function automatic logic f(int a);
    logic nn; nn = 1; nn -= 0; return nn;
  endfunction
  assign o = f(3);
endmodule
