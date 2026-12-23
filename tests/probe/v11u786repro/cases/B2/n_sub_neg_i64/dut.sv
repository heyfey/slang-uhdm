module m(output logic [31:0] o);
  function automatic longint f(int a);
    longint nn; nn = 1; nn -= 3; return nn;
  endfunction
  assign o = f(3);
endmodule
