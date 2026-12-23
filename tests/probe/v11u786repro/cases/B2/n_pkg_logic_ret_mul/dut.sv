package pk;
  function automatic logic [31:0] f(int a);
    logic [31:0] nn; nn = 6; nn *= a; return nn;
  endfunction
endpackage
module m(output logic [31:0] o);
  assign o = pk::f(3);
endmodule
