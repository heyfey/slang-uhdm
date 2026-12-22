module m(output logic [31:0] o);
  function automatic bit [3:0] f(int a);
    bit [3:0] nn; nn = 1; nn -= 3; return nn;
  endfunction
  assign o = f(3);
endmodule
