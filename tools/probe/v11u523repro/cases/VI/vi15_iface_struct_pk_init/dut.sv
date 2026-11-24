typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
interface i_if;
  s3_t [1:0] x = '{default: '0};
  s3_t [1:0] y = 6'h2a;
endinterface
module top(output logic [11:0] o);
  i_if f();
  assign o = {f.x, f.y};
endmodule
