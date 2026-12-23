module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  for (genvar i = 0; i < 2; i++) begin : g
    a_t [1:0] v;
    assign v = 16'h1234 + i;
  end
  assign o = g[1].v;
endmodule
