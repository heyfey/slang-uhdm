module top(input logic [7:0] x, output logic [7:0] q);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  for (genvar j = 0; j < 2; j++) begin : g
    s_t sl;
    assign sl = x;
    assign q[j*4 +: 4] = 4'(sl.b);
  end
endmodule
