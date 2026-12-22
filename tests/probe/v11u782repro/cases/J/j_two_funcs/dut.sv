// § cloneBuiltinTsInstHomeTop782 (two functions, the second calling the first)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return k;
  endfunction
  function automatic int g(int k);
    int e[$];
    e.push_back(k);
    return f(k);
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
