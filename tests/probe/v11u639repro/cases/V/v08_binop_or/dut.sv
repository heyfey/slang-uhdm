typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic [8:0] x, output logic [8:0] o);
  always_comb o = x | pkt_s'{ok: 1'b1, default: '0};
endmodule
