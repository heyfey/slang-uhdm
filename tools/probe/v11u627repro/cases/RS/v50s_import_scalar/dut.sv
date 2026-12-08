package pk;
  typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
endpackage
module dut import pk::*; #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT bus;
  assign bus = '0;
  assign y = bus.pay;
endmodule
