package p;
  parameter struct packed { logic [3:0] a; } A = '{a: 4'h3};
endpackage
import p::*;
module top;
endmodule
