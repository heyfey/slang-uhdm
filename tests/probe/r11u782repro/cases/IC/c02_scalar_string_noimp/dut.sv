// § cloneBuiltinTsInstHomeTop782 (pair left of c01: no package imports p, no clone)
package p;
  function automatic int f(int k);
    string s;
    s = "a";
    return k;
  endfunction
endpackage
package q;
endpackage
module top;
  import q::*;
endmodule
