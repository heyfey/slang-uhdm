module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] f; logic [7:0] g; } s_t;
  s_t s;
  assign s.f = 8'b11111111 + 8'b00000001;
  assign s.g = 8'b0;
  assign o = s.f;
endmodule
