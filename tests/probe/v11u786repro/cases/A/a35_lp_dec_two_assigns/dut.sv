module m(output logic [31:0] o, p);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int Q = 6;
  localparam int R = 'd6;
  assign o = f(Q);
  assign p = f(R);
endmodule
