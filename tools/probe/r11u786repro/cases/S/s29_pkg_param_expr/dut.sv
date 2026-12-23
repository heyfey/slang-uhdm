// pass 786 grid S: s21 with an expression of the package parameter
package p;
  localparam bit [63:0] Q = 64'h4;
endpackage
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(p::Q + 64'h1);
endmodule
