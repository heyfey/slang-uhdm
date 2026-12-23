module m(output logic [31:0] o);
  function automatic bit [7:0] f(bit [7:0] a);
    bit [7:0] nn; nn = 6; nn /= a; return nn;
  endfunction
  assign o = f(8'd2);
endmodule
