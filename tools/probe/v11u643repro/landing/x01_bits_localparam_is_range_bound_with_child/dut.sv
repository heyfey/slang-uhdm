module child #(parameter longint B = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module leaf #(parameter type tag_t = logic) (input logic [63:0] d, output logic wr);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  logic [B:0] v;
  assign v = d[B:0];
  child u (.w(v[0]), .ow(wr));
endmodule
module dut (input logic [63:0] d, output logic wr);
  leaf #(.tag_t(logic [43:0])) u (.d(d), .wr(wr));
endmodule
