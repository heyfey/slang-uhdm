package p;
  typedef enum logic [1:0] { U = 2'h1, S = 2'h2, M = 2'h3 } e_t;
  typedef struct packed { logic a; e_t m; logic b; } s_t;
  parameter s_t R = '{a: 1'b0, m: U, b: 1'b0};
endpackage
module dut import p::*; (output logic [3:0] o);
  leaf #(.Width(4), .RV({R})) l (.o(o));
endmodule
module leaf #(parameter int unsigned Width = 4, parameter logic [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
