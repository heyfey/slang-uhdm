module dut (input logic [1:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] f; logic [1:0] e; } p_t;
  localparam p_t PDef = '{f: 2'b01, e: 2'b10};
  p_t ap[4];
  always_comb ap = '{default: '0};
  assign o = ap[i] ^ PDef;
endmodule
