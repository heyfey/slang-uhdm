// § cloneBuiltinTsInstHomeTop782 (a string queue element)
package p;
  function automatic int f(int k);
    string d[$];
    return d.size() + k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
