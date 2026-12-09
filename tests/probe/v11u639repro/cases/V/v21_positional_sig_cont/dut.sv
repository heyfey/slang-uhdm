typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic [2:0] h, input logic [4:0] l, output logic [8:0] o);
  assign o = pkt_s'{h, l + 5'd1, 1'b0};
endmodule
