module m(output logic [31:0] o);
  function automatic logic [31:0] f(logic [31:0] a);
    logic [31:0] nn; nn = 6; nn += a; return nn;
  endfunction
  assign o = f(2);
endmodule
