typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
module child(input logic [3:0] d, output var e_t [1:0] o [2]);
  assign o[0] = d;
  assign o[1] = ~d;
endmodule
module top(input logic [3:0] d, output logic [7:0] o);
  e_t [1:0] a [2];
  child u(.d(d), .o(a));
  assign o = {a[0], a[1]};
endmodule
