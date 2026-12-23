// pass 786 grid S: s12 with the int localparam initialized from another int localparam `= 4`
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int R = 4;
  localparam int Q = R;
  assign o = f(Q);
endmodule
