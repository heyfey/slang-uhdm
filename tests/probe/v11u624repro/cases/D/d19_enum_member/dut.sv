module top(input logic [1:0] i, output logic [3:0] o);
  typedef enum logic [1:0] {SA, SB, SC} e_t;
  typedef struct packed { logic [1:0] f; e_t e; } p_t;
  localparam p_t PD = '{f: 2'b01, e: SC};
  p_t a [4];
  always_comb a = '{default: PD};
  assign o = a[i];
endmodule
