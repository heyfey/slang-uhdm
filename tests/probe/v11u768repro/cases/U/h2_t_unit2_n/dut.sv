package q;
  parameter int QA = 3;
  parameter int QB = QA;
endpackage
package p;
  typedef bit [7:0] f_t;
  parameter f_t ON = 8'h08;
  parameter f_t ALL = ON;
  parameter f_t DEF = ALL;
endpackage
import q::*;
import p::*;
module top;
endmodule
