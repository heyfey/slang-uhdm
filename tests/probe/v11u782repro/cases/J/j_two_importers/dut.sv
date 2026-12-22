// § cloneBuiltinTsInstHomeTop782 (two importing packages)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
package q2;
  import p::*;
endpackage
module top;
  import q::*;
  import q2::*;
endmodule
