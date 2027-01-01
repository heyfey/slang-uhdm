typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module t(output logic [7:0] y);
  localparam s_t [1:0] P [2] = '{'{'{4'h1, 4'h2}, '{4'h3, 4'h4}}, '{'{4'h5, 4'h6}, '{4'h7, 4'h8}}};
  assign y = P[0][0];
endmodule
