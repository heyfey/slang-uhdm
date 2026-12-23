typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
module top(input logic [2:0] d, output logic [5:0] o);
  wire s3_t [1:0] r [2];
  assign r[0] = {d, d};
  assign r[1] = {~d, d};
  assign o = r[d[0]];
endmodule
