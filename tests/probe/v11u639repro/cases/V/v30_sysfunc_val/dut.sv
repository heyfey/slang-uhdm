typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic [7:0] w, output pkt_s o);
  always_comb o = pkt_s'{len: $bits(w), hdr: 3'($clog2(8)), default: '0};
endmodule
