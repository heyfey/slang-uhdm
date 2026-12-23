typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
module child(input wire e_t [1:0] i [2], output logic [3:0] o);
  assign o = i[0] ^ i[1];
endmodule
module top(input logic [3:0] d, output logic [3:0] o);
  e_t [1:0] a [2];
  assign a[0] = d;
  assign a[1] = ~d;
  child u(.i(a), .o(o));
endmodule
