typedef enum logic [3:0] { EA = 4'd2, EB = 4'd5 } e_t;
typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
typedef int myint_t;
typedef logic [3:0] nib_t;
module top #(parameter T = "G", parameter K = 2) (output logic [63:0] q, output logic [63:0] q2);
  if (T == "G") begin : g
    shortreal v = 2.0;
    assign q = int'(v);
    assign q2 = int'(v) + K;
  end
endmodule
