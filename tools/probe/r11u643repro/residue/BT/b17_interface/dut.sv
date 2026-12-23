interface ifc #(parameter type tag_t = logic) ();
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  logic [31:0] y;
  assign y = B;
endinterface
module dut (output logic [31:0] y);
  ifc #(.tag_t(logic [43:0])) u ();
  assign y = u.y;
endmodule
