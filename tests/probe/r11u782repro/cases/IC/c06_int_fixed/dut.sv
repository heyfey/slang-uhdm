// § cloneBuiltinTsInstHomeTop782 (a package function's fixed int array local, the package imported by another package)
package p;
  function automatic int f(int k);
    int a[4];
    a[0] = k;
    return a[0];
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
