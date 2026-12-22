// § cloneBuiltinTsInstHomeTop782 (an out-of-body class method's int queue local, copied into the importing package)
package p;
  class c;
    extern function int m(int k);
  endclass
  function int c::m(int k);
    int d[$];
    d.push_back(k);
    return d[0];
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
