// pass 789 grid V (the 786 verifier's a30): v10 with the localparam declared in the generate block
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  if (1) begin : g
    localparam int Q = 6;
    assign o = f(Q);
  end
endmodule
