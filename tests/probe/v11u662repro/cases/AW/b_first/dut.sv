package P;
  typedef struct packed { logic [1:0] f; logic g; } S;
  typedef S [1:0] SA;
  typedef enum logic [1:0] {A0, A1} E;
endpackage
module m import P::*; (S [1:0] b, input logic x, output logic y);
  logic w;
  assign y = x;
endmodule
module top import P::*; ();
  logic x;
  logic [2:0] y;
  wire S [1:0] bb;
  m u(.x(x), .b(bb), .y(y[0]));
endmodule
