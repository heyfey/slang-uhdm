package p;
  typedef bit [3:0] f_t;
  parameter f_t A = (1<<1);
  parameter f_t E = (1<<2);
  parameter f_t B = E+2;
endpackage
import p::*;
module top(input f_t x, output logic y);
  always_comb
    case (x)
      A: y = 1'b0;
      B: y = 1'b1;
      default: y = 1'b0;
    endcase
endmodule
