module dut (output logic [31:0] n);
  typedef logic [3:0] r_t;
  typedef r_t [1:0] rr_t;
  typedef struct packed { logic [$bits(rr_t)-1:0] m; } ex_t;
  assign n = $bits(ex_t);
endmodule
