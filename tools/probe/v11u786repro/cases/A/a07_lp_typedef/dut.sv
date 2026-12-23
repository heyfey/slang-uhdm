module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  typedef bit [63:0] w_t;
  localparam w_t Q = 6;
  assign o = f(Q);
endmodule
