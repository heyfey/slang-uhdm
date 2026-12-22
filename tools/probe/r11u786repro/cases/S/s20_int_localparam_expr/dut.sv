// pass 786 grid S: s12 with an expression of the int localparam
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int Q = 4;
  assign o = f(Q + 1);
endmodule
