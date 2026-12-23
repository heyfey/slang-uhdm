package pk;
  typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
endpackage
module dut #(parameter type PT = pk::pkt_s) (output logic [2:0] y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1].pay;
endmodule
