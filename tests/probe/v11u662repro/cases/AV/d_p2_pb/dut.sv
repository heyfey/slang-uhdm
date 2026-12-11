package P;
  typedef struct packed { logic [1:0] f; logic g; } S;
  typedef S [1:0] SA;
  typedef enum logic [1:0] {A0, A1} E;
  typedef union packed { logic [2:0] u; S s; } U;
  typedef logic [3:0] V;
  typedef S S2;
endpackage
module m import P::*; (input logic x, S [1:0][2:0] b, output logic y);
  logic w;
  assign y = x;
endmodule
module top;
  logic x, y;
  P::S [1:0][2:0] bb;
  m u(.x(x), .b(bb), .y(y));
endmodule
