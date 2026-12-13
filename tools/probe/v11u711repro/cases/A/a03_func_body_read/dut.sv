package cf;
  typedef struct packed { int unsigned LEN; logic [7:0] ID; } lane_t;
  typedef struct packed { lane_t LN; int unsigned CNT; } top_t;
  localparam top_t BASE = '{LN: '{LEN: 64, ID: 8'hA5}, CNT: 3};
endpackage
interface link #(parameter cf::top_t T = cf::BASE);
  function automatic int unsigned getw();
    return T.LN.LEN;
  endfunction
  logic [63:0] v;
  wire [31:0] w = getw();
endinterface
module user (link lk, output logic [3:0] y);
  assign y = lk.v[3:0];
endmodule
module top (input logic [15:0] a, output logic [3:0] y);
  link k ();
  assign k.v = a;
  user u (.lk(k), .y(y));
endmodule
