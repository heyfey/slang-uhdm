module m(output logic [31:0] o);
  function automatic bit [31:0] f(bit [31:0] a);
    bit [31:0] nn; nn = 6; nn *= a; return nn;
  endfunction
  assign o = f(2);
endmodule
