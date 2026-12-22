// pass 786 grid S: s01 with the comparison in a local's declaration initializer
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn = ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(64'h4);
endmodule
