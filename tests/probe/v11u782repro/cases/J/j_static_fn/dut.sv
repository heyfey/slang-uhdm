// § cloneBuiltinTsInstHomeTop782 (a static function)
package p;
  function int f(int k);
    int d[$];
    d.push_back(k);
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
