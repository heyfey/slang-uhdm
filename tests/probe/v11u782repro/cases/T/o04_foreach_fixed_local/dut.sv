// § cloneBuiltinTsLoopVarAbstain782v (pair side: a foreach over a fixed int local; the loop variable's reference keeps its binding, the element's references are still copied: equal)
package p;
  function automatic int f(int k);
    int v [4];
    int n;
    n = 0;
    foreach (v[i]) n += v[i];
    return n + k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
