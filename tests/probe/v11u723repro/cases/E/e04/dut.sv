package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
  typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } un_t;
endpackage
module dut import p::*; (input logic s, output logic [3:0] o);
  localparam info_t [1:0] P = '{'{a: '1, off: 'd3}, '{a: 1, off: 3}};
  assign o = P[s];
endmodule
