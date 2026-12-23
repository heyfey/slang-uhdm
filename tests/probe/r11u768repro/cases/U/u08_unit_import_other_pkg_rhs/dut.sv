package q;
  parameter int ON = 3;
endpackage
package p;
  parameter int ALL = q::ON;
  parameter int DEF = ALL;
endpackage
import p::*;
module top;
endmodule
