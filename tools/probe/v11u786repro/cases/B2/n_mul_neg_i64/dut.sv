module m(output logic [31:0] o);
  function automatic longint f(int a);
    longint nn; nn = 3; nn *= a; return nn;
  endfunction
  assign o = f(-2);
endmodule
