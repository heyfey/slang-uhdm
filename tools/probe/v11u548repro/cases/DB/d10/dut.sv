module dut #(parameter int AW = 8) (output logic [31:0] n);
  typedef enum logic [AW-1:0] { X, Y } e_t;
  typedef struct packed { logic [$bits(e_t)-1:0] m; } ex_t;
  assign n = $bits(ex_t);
endmodule
