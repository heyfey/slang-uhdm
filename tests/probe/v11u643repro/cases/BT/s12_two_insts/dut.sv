module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y, output logic [31:0] y2);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
  leaf #(.tag_t(logic [2:0])) u2 (.y(y2));
endmodule
