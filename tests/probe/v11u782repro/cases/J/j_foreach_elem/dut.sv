// § cloneBuiltinTsInstHomeTop782 (a foreach over the queue in the copied function)
package p;
  function automatic int f();
    int d[$];
    int acc;
    acc = 0;
    foreach (d[i]) acc += d[i];
    return acc;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top;
  import q::*;
endmodule
