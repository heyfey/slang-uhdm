typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module t(output logic [7:0] y);
  localparam s_t P = '{4'h1, 4'h2};
  assign y = P;
endmodule
