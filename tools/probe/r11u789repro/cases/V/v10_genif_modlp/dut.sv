// pass 789 grid V (the 786 verifier's a29): a module localparam `int Q = 6` as the actual in a generate-if, onto the module's port
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int Q = 6;
  if (1) begin : g
    assign o = f(Q);
  end
endmodule
