package cf;
  typedef struct packed { int unsigned LEN; int unsigned ID; } lane_t;
  typedef struct packed { lane_t LN; int unsigned CNT; } top_t;
  localparam top_t BASE = '{LN: '{default: 16}, CNT: 3};
endpackage
interface link #(parameter cf::top_t T = cf::BASE);
  localparam int unsigned LW = T.LN.LEN;
  logic [LW-1:0] v;
endinterface
module user (link lk, output logic [3:0] y);
  assign y = lk.v[3:0];
endmodule
module top (input logic [15:0] a, output logic [3:0] y);
  link k ();
  assign k.v = a;
  user u (.lk(k), .y(y));
endmodule
