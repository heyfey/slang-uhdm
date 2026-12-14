package pkg;
  typedef struct packed { int unsigned idx; logic [31:0] start_addr; logic [31:0] end_addr; } r_t;
endpackage
module dut (output logic [95:0] o);
  typedef pkg::r_t rule_t;
  localparam rule_t M = '{idx: 32'd1, start_addr: 32'h00000000, end_addr: 32'h08000000};
  assign o = M;
endmodule
