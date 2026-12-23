module child #(parameter int AW = 8) (output logic [31:0] n);
  typedef logic [AW-1:0] r_t;
  typedef logic [7:0] f_t;
  typedef struct packed { logic [$bits(f_t)-1:0] m; logic [$bits(r_t)-1:0] k; } ex_t;
  typedef struct packed { logic [$bits(f_t)-1:0] m; } fx_t;
  assign n = $bits(ex_t) + $bits(fx_t);
endmodule
module dut (output logic [31:0] n, output logic [31:0] q);
  child #(.AW(12)) u (.n(n));
  child v (.n(q));
endmodule
