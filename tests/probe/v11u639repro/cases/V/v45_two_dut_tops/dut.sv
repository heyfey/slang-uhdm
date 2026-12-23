typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module a1 (output pkt_s o);
  always_comb o = pkt_s'{hdr: 3'd3, default: '0};
endmodule
module dut (output pkt_s o);
  a1 u(.o(o));
endmodule
