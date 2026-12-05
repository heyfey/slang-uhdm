module top(input logic [7:0] x, input logic [3:0] z, output logic [7:0] q);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef logic [3:0] t4;
  s_t st;
  assign st = x;
  for (genvar j = 0; j < 2; j++) begin : g
    assign q[j*4 +: 4] = 4'($unsigned(z) | $unsigned(st.b));
  end
endmodule
