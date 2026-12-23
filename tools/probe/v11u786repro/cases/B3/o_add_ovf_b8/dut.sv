module m(output logic [31:0] o);
  function automatic bit [7:0] f(int a);
    bit [7:0] nn; nn = 200; nn += 100; return nn;
  endfunction
  assign o = f(3);
endmodule
