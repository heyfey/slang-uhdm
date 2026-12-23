typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module sub #(parameter logic [2:0] H = 3'd1) (output pkt_s o);
  assign o = pkt_s'{hdr: H, default: '0};
endmodule
module dut (output pkt_s o1, o2);
  sub u1(.o(o1));
  sub #(.H(3'd6)) u2(.o(o2));
endmodule
