module m(output logic [31:0] o);
  function automatic logic signed [31:0] f(logic signed [31:0] a);
    logic signed [31:0] nn; nn = 6; nn += a; return nn;
  endfunction
  assign o = f(2);
endmodule
