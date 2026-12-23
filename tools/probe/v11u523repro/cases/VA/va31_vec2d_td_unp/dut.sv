typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
module top(input logic [3:0] d, output logic [15:0] o);
  nib2_t [1:0] a [2];
  assign a[0] = {d, d, ~d, d};
  assign a[1] = ~a[0];
  assign o = a[d[0]];
endmodule
