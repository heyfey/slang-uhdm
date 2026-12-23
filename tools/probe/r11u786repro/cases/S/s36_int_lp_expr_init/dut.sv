// pass 786 grid S: s12 with the int localparam initialized by an expression of unsized decimals
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int Q = 2 + 2;
  assign o = f(Q);
endmodule
