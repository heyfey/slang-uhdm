package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::*;
import p::K;
program pg;
  class C;
    int x = K;
  endclass
  C c;
  initial $display(K + L);
endprogram
module top(output int o);
  assign o = 1;
endmodule
