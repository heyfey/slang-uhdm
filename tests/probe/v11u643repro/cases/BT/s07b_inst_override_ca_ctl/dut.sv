module sub #(parameter int N = 1) (output logic [31:0] y);
  assign y = N;
endmodule
module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  sub #(.N(B)) s (.y(y));
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
