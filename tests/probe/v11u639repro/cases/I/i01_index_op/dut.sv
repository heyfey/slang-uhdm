typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic [7:0] m [512], output logic [7:0] o);
  always_comb o = m[pkt_s'{hdr: 3'd1, default: '0} + 9'd0];
endmodule
