package pkg;
  typedef struct packed { int unsigned idx; logic [31:0] start_addr; logic [31:0] end_addr; } r_t;
endpackage
module dut #(parameter type rule_t = pkg::r_t) (output logic [191:0] o);
  localparam rule_t [1:0] M = '{ '{idx: 32'd0, start_addr: 32'h80000000, end_addr: 32'h80004000}, '{idx: 32'd1, start_addr: 32'h00000000, end_addr: 32'h08000000}};
  assign o = M;
endmodule
