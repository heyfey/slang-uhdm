module dut (output logic [31:0] n);
  typedef logic [7:0] r_t;
  typedef struct packed { r_t addr; } fl_t;
  typedef struct packed { logic [$bits(fl_t)-1:0] mask; } ex_t;
  assign n = $bits(ex_t);
endmodule
