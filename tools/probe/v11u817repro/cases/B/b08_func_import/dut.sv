package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::*;
module top(output int o);
  function automatic int g();
    import p::K;
    return K;
  endfunction
  assign o = g() + L;
endmodule
