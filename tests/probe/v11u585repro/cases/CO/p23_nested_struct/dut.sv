module top(input logic [7:0] x, output logic [7:0] q);
  typedef struct packed { logic [1:0] c; logic [1:0] d; } i_t;
  typedef struct packed { i_t a; logic [3:0] b; } s_t;
  s_t st;
  assign st = x;
  for (genvar j = 0; j < 2; j++) begin : g
    assign q[j*4 +: 4] = 4'(st.a.c);
  end
endmodule
