// pass 786 grid L: `-=` with an unsigned 2-state return type
module m(output logic [31:0] o);
  function automatic bit [31:0] f(int a);
    bit [31:0] nn; nn = a; nn -= 1; return nn;
  endfunction
  assign o = f(3);
endmodule
