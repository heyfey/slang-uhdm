typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
typedef enum logic [4:0] {A0, A1, A2} ae_e;
module dut #(parameter type PT = logic [4:0]) (output logic y);
  PT [1:0] bus;
  assign bus = '1;
  assign y = bus[1][0];
endmodule
