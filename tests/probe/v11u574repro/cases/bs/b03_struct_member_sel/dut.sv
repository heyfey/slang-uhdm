module dut(input logic [15:0] v, output logic [7:0] y);
  typedef struct packed { logic [3:0][3:0] f; } s_t;
  localparam s_t S = '{f: {4'd1, 4'd2, 4'd3, 4'd7}};
  assign y = v[S.f[0]:0];
endmodule
