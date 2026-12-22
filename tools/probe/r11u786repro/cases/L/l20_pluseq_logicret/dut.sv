// pass 786 grid L: `+=` with a 4-state vector return type
module m(output logic [31:0] o);
  function automatic logic [31:0] f(int a);
    logic [31:0] nn; nn = a; nn += 1; return nn;
  endfunction
  assign o = f(3);
endmodule
