typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
interface t_if;
  ea_t [1:0] x;
endinterface
module top(input logic [7:0] d, output logic [7:0] o);
  t_if f();
  assign f.x = d;
  assign o = f.x;
endmodule
