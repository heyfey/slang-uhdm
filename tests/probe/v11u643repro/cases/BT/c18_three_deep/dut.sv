module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t t; } in_t;
  typedef struct packed { in_t i; logic [1:0] k; } mid_t;
  typedef struct packed { mid_t m; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
