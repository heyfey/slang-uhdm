// pass 782 grid IC: a package function's queue local of a package typedef element, the package imported by another package
package p;
  typedef int word_t;
  function automatic int f(int k);
    word_t d[$];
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
