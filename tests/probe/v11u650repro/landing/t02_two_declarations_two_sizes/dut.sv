module dut (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  s_t a [2];
  s_t b [3];
  assign a[0] = D;
  assign b[0] = D;
  assign o = a[0] ^ b[0];
endmodule
