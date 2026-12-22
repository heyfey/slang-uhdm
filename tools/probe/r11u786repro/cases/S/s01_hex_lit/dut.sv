// pass 786 grid S: rule S of law 287 (a comparison of a formal's select in an assignment), the actual a sized hex literal (as k14)
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(64'h4);
endmodule
