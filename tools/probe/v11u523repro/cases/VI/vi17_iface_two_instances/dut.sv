typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
interface m_if;
  e_t [1:0] x;
  s3_t [2:0] y;
endinterface
module top(input logic [3:0] d, output logic [19:0] o);
  m_if f(), g();
  assign f.x = d;
  assign g.x = ~d;
  assign f.y = {3{d[2:0]}};
  assign g.y = '0;
  assign o = {f.x, g.x, f.y[1:0], g.y[0]};
endmodule
