package P;
  typedef struct packed { logic [1:0] f; logic g; } S;
  typedef S [1:0] SA;
  typedef enum logic [1:0] {A0, A1} E;
endpackage
module m import P::*; (input logic x, S [1:0] b, b2, output logic y);
  logic w;
  assign y = x;
endmodule
module top import P::*; ();
  logic x;
  logic [2:0] y;
  S [1:0] bb, bb2;
  m u(.x(x), .b(bb), .b2(bb2), .y(y[0]));
endmodule
