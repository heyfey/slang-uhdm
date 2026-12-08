typedef enum logic [1:0] {IDLE, RUN, STOP} st_e;
typedef struct packed { st_e st; logic [2:0] pay; } pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [2:0] bus;
  assign bus = '0;
  assign y = bus[0].pay;
endmodule
