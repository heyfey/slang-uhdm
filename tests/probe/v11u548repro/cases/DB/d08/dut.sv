localparam int UW = 6;
typedef logic [UW-1:0] u_t;
module dut (output logic [31:0] n);
  typedef struct packed { logic [$bits(u_t)-1:0] m; } ex_t;
  assign n = $bits(ex_t);
endmodule
