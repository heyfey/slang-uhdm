module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  assign y = $bits(entry_t) + 1;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
