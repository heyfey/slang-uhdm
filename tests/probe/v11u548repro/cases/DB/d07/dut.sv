package pk;
  typedef logic [7:0] r_t;
endpackage
module dut (output logic [31:0] n);
  import pk::*;
  typedef struct packed { logic [$bits(r_t)-1:0] m; logic z; } ex_t;
  assign n = $bits(ex_t);
endmodule
