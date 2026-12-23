typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module sub (input pkt_s i, output logic [8:0] o);
  assign o = i;
endmodule
module dut (input logic [2:0] x, output logic [8:0] o);
  sub u(.i(pkt_s'{x, 5'd0, 1'b1}), .o(o));
endmodule
