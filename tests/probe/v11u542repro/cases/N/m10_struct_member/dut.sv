module dut (input logic [6:0] s, output logic [6:0] w);
  typedef struct packed { logic [3:-2] x; logic y; } s_t;
  s_t r;
  assign r = s;
  assign w = r;
endmodule
