module m(output logic [31:0] o);
  function automatic logic [31:0] f(int a);
    bit [31:0] nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
