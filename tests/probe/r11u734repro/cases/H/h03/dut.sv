package p;
  typedef enum logic [1:0] {U = 2'b00, M = 2'b11} e_t;
endpackage
module csr #(parameter int unsigned Width = 32, parameter bit [Width-1:0] RV = '0) (output logic [Width-1:0] o);
  assign o = RV;
endmodule
module top import p::*; (output logic [4:0] o);
  typedef struct packed {logic a; e_t m; logic b; logic c;} s_t;
  localparam s_t R = '{a: 1'b0, m: M, b: 1'b0, c: 1'b1};
  csr #(.Width($bits(s_t)), .RV({R})) u(.o);
endmodule
