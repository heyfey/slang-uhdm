module t(output logic [7:0] y);
  typedef struct packed { logic [1:0][3:0] a; logic [3:0] b; } r_t;
  localparam r_t P = '{'{4'h1, 4'h2}, 4'h3};
  assign y = P[7:0];
endmodule
