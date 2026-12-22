// pass 786 grid S: s01 with the function in a package
package p;
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
endpackage
module m(output logic [31:0] o);
  assign o = p::f(64'h4);
endmodule
