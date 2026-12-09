module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  logic [$bits(entry_t)-1:0] r;
  assign r = '1;
  assign y = r;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
