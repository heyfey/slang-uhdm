module m(output logic [31:0] o);
  function automatic logic signed [31:0] f(int a);
    logic signed [31:0] nn; nn = 6; nn *= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
