module top(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PD = '{f: 2'b01, e: 2'b10};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
module top2(input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t QD = '{f: 2'b10, e: 2'b01};
  p_t a [4];
  always_comb a = '{default: QD};
  assign o = a[i];
endmodule
