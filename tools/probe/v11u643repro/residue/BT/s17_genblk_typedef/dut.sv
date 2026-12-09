module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  if (1) begin : g
    typedef struct packed { tag_t tag; logic v; } entry_t;
    localparam int unsigned B = $bits(entry_t);
    assign y = B;
  end
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
