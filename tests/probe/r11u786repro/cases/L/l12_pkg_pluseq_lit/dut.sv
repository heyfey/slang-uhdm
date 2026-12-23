// pass 786 grid L: l01 with the function in a package
package p;
  function automatic int f(int a);
    int nn; nn = a; nn += 1; return nn;
  endfunction
endpackage
module m(output logic [31:0] o);
  assign o = p::f(3);
endmodule
