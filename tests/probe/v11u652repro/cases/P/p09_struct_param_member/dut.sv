module wrap (output logic [7:0] w);
  typedef struct packed { logic [7:0] f; logic [7:0] g; } s_t;
  localparam s_t S = '{f: 8'h35, g: 8'h11};
  assign w = S.f[3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
