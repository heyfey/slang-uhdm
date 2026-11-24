// v11u530 attack IM: a sibling module imports the package and has a port named like the parameter
package kp;
  typedef struct packed { logic [95:0] P; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443)};
endpackage
module sub(input logic [3:0] A, output logic [3:0] o);
  import kp::*;
  assign o = A;
endmodule
module top(output logic [3:0] o);
  import kp::*;
  sub u(.A(4'h1), .o(o));
endmodule
