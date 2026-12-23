module leaf (y);
  output logic [31:0] y;
  typedef struct packed { logic [4:0] a; } ms_t;
  parameter type tag_t = ms_t;
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
