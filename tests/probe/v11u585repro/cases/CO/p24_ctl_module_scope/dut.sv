module top(input logic [7:0] x, input logic [3:0] z, output logic [7:0] q);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t st;
  assign st = x;
  assign q[3:0] = 4'(st.a);
  assign q[7:4] = 4'($unsigned(z));
endmodule
