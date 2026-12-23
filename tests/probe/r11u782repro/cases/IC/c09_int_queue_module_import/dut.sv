// § cloneBuiltinTsInstHomeTop782 (pair left of c03: a module imports p directly, no importing package, no clone)
package p;
  function automatic int f(int k);
    int d[$];
    d.push_back(k);
    return d[0];
  endfunction
endpackage
module top(input int k, output int r);
  import p::*;
  assign r = f(k);
endmodule
