// pass 786 grid S: s01 with the select read from a local copied from the formal
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; bit [63:0] l; nn = 0; l = a; nn += ((l[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(64'h4);
endmodule
