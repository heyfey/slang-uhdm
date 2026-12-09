module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module mid #(parameter type T = logic [3:0]) (output logic [31:0] y);
  leaf #(.tag_t(T)) u (.y(y));
endmodule
module dut (output logic [31:0] y);
  mid #(.T(logic [9:0])) m (.y(y));
endmodule
