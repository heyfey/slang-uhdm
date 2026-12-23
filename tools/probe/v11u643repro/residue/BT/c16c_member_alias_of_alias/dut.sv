module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef tag_t t2_t;
  typedef t2_t t3_t;
  typedef struct packed { t3_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
