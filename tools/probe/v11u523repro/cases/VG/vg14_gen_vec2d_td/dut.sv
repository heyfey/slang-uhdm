typedef struct packed { logic [1:0] a; logic b; } s3_t;
typedef enum logic [1:0] { E0, E1, E2 } e_t;
typedef logic [3:0] nib_t;
typedef logic [1:0][3:0] nib2_t;
typedef e_t [1:0] ea_t;
module top(input logic [3:0] d, output logic [15:0] o);
  if (1) begin : g
    nib2_t [1:0] w;
    assign w = {d, ~d, d, d};
    assign o = w;
  end
endmodule
