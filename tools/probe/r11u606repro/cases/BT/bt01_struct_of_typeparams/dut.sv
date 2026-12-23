module leaf #(parameter type tag_t = logic, parameter type id_t = logic) (output logic [31:0] n);
  typedef struct packed { tag_t tag; id_t id; logic v; } entry_t;
  localparam int unsigned EB = $bits(entry_t);
  assign n = EB;
endmodule
module dut (output logic [31:0] n);
  leaf #(.tag_t(logic [43:0]), .id_t(logic [4:0])) u (.n(n));
endmodule
