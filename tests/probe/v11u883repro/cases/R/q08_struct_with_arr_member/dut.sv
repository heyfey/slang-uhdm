module t(output logic [7:0] y);
  typedef struct packed { logic [1:0][3:0] a; } r_t;
  localparam r_t P [2] = '{'{'{4'h1, 4'h2}}, '{'{4'h3, 4'h4}}};
  assign y = P[0];
endmodule
