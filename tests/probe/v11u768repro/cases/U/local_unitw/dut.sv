package p;
  typedef bit [7:0] f_t;
  parameter f_t ON = 8'h08;
  localparam f_t ALL = ON;
  localparam f_t DEF = ALL;
endpackage
import p::*;
module top;
  localparam int L = DEF;
endmodule
