module m(output logic [31:0] o);
  function automatic integer f(int a);
    integer nn; nn = 1; nn -= 3; return nn;
  endfunction
  assign o = f(3);
endmodule
