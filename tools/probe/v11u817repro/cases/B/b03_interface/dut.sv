package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::K;
import p::*;
interface ifc;
  class C;
    int x = K;
  endclass
  logic [K-1:0] d;
  logic [L-1:0] e;
endinterface
module top(output int o);
  ifc i();
  assign o = $bits(i.d);
endmodule
