package P;
  typedef struct packed { logic [3:0] a; logic b; } S5;
  typedef struct packed { bit [3:0] a; logic b; } B5;
endpackage
import P::*;
module top (output logic [3:0] o, S5 [1:0] b);
  assign o = 4'd1;
  assign b = '0;
endmodule
