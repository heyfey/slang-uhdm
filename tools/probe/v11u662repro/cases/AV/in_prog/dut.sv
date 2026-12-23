typedef struct packed { logic [1:0] f; logic g; } S;
typedef S [1:0] SA;
typedef enum logic [1:0] {A0, A1} E;
typedef S S2;
program pr (input logic x, S [1:0] b, output logic y);
  logic w;
endprogram
module top;
  logic x, y;
  S [1:0] bb;
  pr p(.x(x), .b(bb), .y(y));
endmodule
