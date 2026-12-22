// § cloneBuiltinTsInstHomeTop782 (a fixed unpacked int array local)
package p;
  function automatic int f(int k);
    int v [4];
    v[0] = k;
    return v[0];
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
