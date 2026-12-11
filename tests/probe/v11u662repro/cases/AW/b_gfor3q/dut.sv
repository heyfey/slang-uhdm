package P;
  typedef struct packed { logic [1:0] f; logic g; } S;
  typedef S [1:0] SA;
  typedef enum logic [1:0] {A0, A1} E;
endpackage
module m import P::*; (input logic x, P::S [1:0] b, output logic y);
  logic w;
  assign y = x;
endmodule
module top import P::*; ();
  logic x;
  logic [2:0] y;
  S [1:0] bb;
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.x(x), .b(bb), .y(y[i]));
  end
endmodule
