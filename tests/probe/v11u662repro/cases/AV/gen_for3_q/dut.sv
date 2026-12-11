package P;
  typedef struct packed { logic [1:0] f; logic g; } S;
  typedef S [1:0] SA;
  typedef enum logic [1:0] {A0, A1} E;
  typedef union packed { logic [2:0] u; S s; } U;
  typedef logic [3:0] V;
  typedef S S2;
endpackage
module m (input logic x, P::S [1:0] b, output logic y);
  logic w;
  assign y = x;
endmodule
module top #(parameter N = 3);
  logic x;
  logic [2:0] y;
  P::S [1:0] bb;
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.x(x), .b(bb), .y(y[i]));
  end
endmodule
