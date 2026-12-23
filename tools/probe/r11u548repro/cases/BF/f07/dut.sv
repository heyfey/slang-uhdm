module child #(parameter int AW = 8) (output logic [31:0] n);
  typedef logic [AW-1:0] r_t;
  typedef struct packed { logic [$bits(r_t)-1:0] m; } ex_t;
  assign n = $bits(ex_t);
endmodule
module dut (output logic [31:0] n);
  child #(.AW(12)) u (.n(n));
endmodule
