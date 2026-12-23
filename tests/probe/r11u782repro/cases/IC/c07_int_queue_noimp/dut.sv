// § cloneBuiltinTsInstHomeTop782 (pair left of c03: no package imports p, no clone)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return d[0];
  endfunction
endpackage
package q;
endpackage
module top;
  import q::*;
endmodule
