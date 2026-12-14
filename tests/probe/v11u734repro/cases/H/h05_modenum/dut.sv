module dut (output logic [3:0] o);
  typedef enum logic [1:0] { U = 2'b00, S = 2'b01, M = 2'b11 } e_t;
  typedef struct packed { logic a; e_t m; logic b; } s_t;
  localparam s_t R = '{a: 1'b0, m: U, b: 1'b0};
  leaf #(.Width(4), .RV({R})) l (.o(o));
endmodule
module leaf #(parameter int unsigned Width = 4, parameter logic [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
