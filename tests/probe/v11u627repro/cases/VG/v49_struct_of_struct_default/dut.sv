typedef struct packed { logic [1:0] a; } in_s;
typedef struct packed { in_s i; logic [2:0] pay; } pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[0].pay;
endmodule
