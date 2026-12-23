package cf;
  typedef struct packed { int unsigned LEN; logic [7:0] ID; } lane_t;
  typedef struct packed { lane_t LN; int unsigned CNT; } top_t;
  localparam top_t BASE = '{LN: '{LEN: 64, ID: 8'hA5}, CNT: 3};
endpackage
interface link #(parameter cf::top_t T = cf::BASE);
  localparam int unsigned LW = T.LN.LEN;
  logic [LW-1:0] v;
endinterface
module user (link lk, output logic [3:0] y);
  assign y = lk.v[3:0];
endmodule
module top (input logic [15:0] a, output logic [11:0] y);
  link k ();
  assign k.v = a;
  for (genvar j = 0; j < 3; j++) begin : gu
    user u (.lk(k), .y(y[j*4 +: 4]));
  end
endmodule
