module leaf #(parameter int W = 1) (output logic [31:0] n);
  typedef struct packed { logic [W-1:0] tag; logic v; } entry_t;
  localparam int unsigned EB = $bits(entry_t);
  assign n = EB;
endmodule
module dut (output logic [31:0] n);
  leaf #(.W(44)) u (.n(n));
endmodule
