module leaf (y);
  parameter type tag_t = logic;
  typedef struct packed { tag_t tag; logic v; } entry_t;
  output logic [$bits(entry_t)-1:0] y;
  assign y = '1;
endmodule
module dut (output logic [44:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
