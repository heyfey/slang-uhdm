module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef tag_t t2_t;
  typedef struct packed { t2_t tag; logic v; } entry_t;
  assign y = $bits(entry_t);
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
