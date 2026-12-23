typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (output pkt_s o);
  initial o = pkt_s'{len: 5'd3, default: '1};
endmodule
