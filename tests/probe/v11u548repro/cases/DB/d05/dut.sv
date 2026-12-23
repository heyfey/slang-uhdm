module dut (output logic [31:0] n, output logic [31:0] k);
  typedef logic [7:0] r_t;
  typedef struct packed { r_t a; logic b; } s_t;
  logic [$bits(s_t)-1:0] v;
  assign v = '1;
  assign n = $bits(v);
  assign k = $bits(s_t);
endmodule
