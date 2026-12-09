module leaf #(parameter type id_t = logic, parameter type tag_t = id_t) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
