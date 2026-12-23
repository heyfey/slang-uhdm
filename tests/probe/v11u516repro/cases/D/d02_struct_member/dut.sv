module dut(output int y);
  typedef struct packed { logic [3:0][7:0] f; } s_t;
  s_t s;
  assign y = $bits(s.f[1]);
endmodule
