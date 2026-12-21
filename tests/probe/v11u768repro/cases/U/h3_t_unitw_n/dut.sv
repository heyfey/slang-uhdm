package p;
  typedef bit [7:0] f_t;
  parameter f_t ON = 8'h08;
  parameter f_t ALL = ON;
  parameter f_t DEF = ALL;
  parameter f_t X3 = DEF;
endpackage
import p::*;
module top;
endmodule
