package P;
  typedef struct packed { logic [1:0] f; logic g; } S;
  typedef S [1:0] SA;
  typedef enum logic [1:0] {A0, A1} E;
endpackage
module m import P::*; (input logic x, S [1:0] b, output logic y);
  logic w;
  sub s(.y(y));
  assign y = x;
endmodule
module sub(output logic y); endmodule
module top import P::*; ();
  logic x;
  logic [2:0] y;
  S [1:0] bb;
  m u(.x(x), .b(bb), .y(y[0]));
endmodule
