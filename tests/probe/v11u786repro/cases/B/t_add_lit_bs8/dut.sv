module m(output logic [31:0] o);
  function automatic bit signed [7:0] f(int a);
    bit signed [7:0] nn; nn = 6; nn += 2; return nn;
  endfunction
  assign o = f(3);
endmodule
