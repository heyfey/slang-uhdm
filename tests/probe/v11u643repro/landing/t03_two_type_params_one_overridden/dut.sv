module leaf #(parameter type tag_t = logic, parameter type dat_t = logic [2:0]) (output logic [31:0] y);
  typedef struct packed { tag_t tag; dat_t dat; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.dat_t(logic [9:0])) u (.y(y));
endmodule
