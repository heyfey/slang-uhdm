module t(input logic [7:0] a, output logic [7:0] y);
  typedef struct { logic signed [7:0] f [2]; } s_t;
  s_t s;
  assign y = s.f[0];
endmodule
