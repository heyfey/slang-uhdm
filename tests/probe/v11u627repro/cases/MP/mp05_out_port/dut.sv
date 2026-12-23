typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
typedef enum logic [4:0] {A0, A1, A2} ae_e;
module dut #(parameter type PT = pkt_s) (output PT [1:0] p, output logic [2:0] y);
  assign y = p[0].pay;
endmodule
