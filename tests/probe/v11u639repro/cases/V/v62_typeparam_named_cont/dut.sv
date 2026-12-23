typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut #(parameter type T = pkt_s) (output logic [8:0] o);
  assign o = pkt_s'{hdr: 3'd1, default: '0};
endmodule
