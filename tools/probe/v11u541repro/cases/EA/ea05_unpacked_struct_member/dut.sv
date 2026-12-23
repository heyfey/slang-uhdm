module dut (input logic [3:0] x, output logic [3:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  typedef struct { e_t [1:0] f [2]; } u_t;
  u_t s;
  assign s.f[0] = x;
  assign s.f[1] = ~x;
  assign o = s.f[0] ^ s.f[1];
endmodule
