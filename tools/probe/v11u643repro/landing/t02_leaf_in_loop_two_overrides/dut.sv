module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf #(.tag_t(logic [3+i:0])) u (.y(y[i]));
  end
endmodule
