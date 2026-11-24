typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
module top(output logic [5:0] q, output logic [3:0] q2);
  if (1) begin : g
    s3_t [1:0] v = 6'h15;
    nib_t w = 4'h9;
    assign q = v;
    assign q2 = w;
  end
endmodule
