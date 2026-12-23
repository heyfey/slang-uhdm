module dut (input logic [31:0] a, output logic [31:0] o);
  typedef logic [7:0] e_t;
  typedef struct packed { e_t [1:0][1:0] f; } s_t;
  s_t s;
  assign s.f = a;
  assign o = s;
endmodule
