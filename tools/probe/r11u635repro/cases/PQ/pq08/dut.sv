package ep;
  typedef logic [1:0] l_t;
  typedef bit [3:0] b_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
module top(input logic [3:0] i, output logic [3:0] o);
  ep::l_t [1:0] v;
  assign v = i; assign o = v;
endmodule
