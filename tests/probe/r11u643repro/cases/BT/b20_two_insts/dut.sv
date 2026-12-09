module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y, output logic [31:0] z);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
  leaf #(.tag_t(logic [7:0])) v (.y(z));
endmodule
