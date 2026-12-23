module dut (output int q);
  typedef struct packed { logic [3:0] a; } s_t;
  typedef s_t t_t [4];
  localparam t_t P = '{4'd1, 4'd2, 4'd3, 4'd4};
  assign q = P[1].a;
endmodule
