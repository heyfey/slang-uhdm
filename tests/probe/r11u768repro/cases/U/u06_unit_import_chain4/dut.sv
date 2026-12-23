package p;
  typedef bit [27:0] f_t;
  parameter f_t ON = (1<<3);
  parameter f_t ALL = ON;
  parameter f_t DEF = ALL;
  parameter f_t X = DEF;
endpackage
import p::*;
module top;
endmodule
