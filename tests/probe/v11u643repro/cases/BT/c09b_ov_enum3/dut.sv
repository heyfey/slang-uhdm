package p;
  typedef enum logic [2:0] {EA, EB} e3_t;
  typedef enum {FA, FB} e32_t;
  typedef struct packed { logic [4:0] a; logic b; } s6_t;
endpackage
module leaf #(parameter type tag_t = logic [7:0]) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.tag_t(p::e3_t)) u (.y(y));
endmodule
