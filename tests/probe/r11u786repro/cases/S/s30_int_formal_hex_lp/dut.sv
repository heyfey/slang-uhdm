// pass 786 grid S: an int formal with a hex-valued localparam actual
module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam bit [63:0] Q = 64'h4;
  assign o = f(Q);
endmodule
