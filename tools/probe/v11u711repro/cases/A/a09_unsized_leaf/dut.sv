package cf;
  typedef struct packed { logic [15:0] LEN; logic [7:0] ID; } lane_t;
  typedef struct packed { lane_t LN; int unsigned CNT; } top_t;
  localparam top_t BASE = '{LN: '{LEN: 'd64, ID: '1}, CNT: 3};
endpackage
interface link #(parameter cf::top_t T = cf::BASE);
  localparam int unsigned LW = T.LN.LEN;
  localparam logic [7:0] IDV = T.LN.ID;
  logic [LW-1:0] v;
endinterface
module user (link lk, output logic [3:0] y);
  assign y = lk.v[3:0] ^ lk.IDV[3:0];
endmodule
module top (input logic [15:0] a, output logic [3:0] y);
  link k ();
  assign k.v = a;
  user u (.lk(k), .y(y));
endmodule
