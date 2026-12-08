typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
module leaf #(parameter type PT = pkt_s) (input PT [1:0] din, output logic [2:0] y);
  assign y = din[1].pay;
endmodule
module dut (input logic [9:0] d, output logic [2:0] y);
  leaf u (.din(d), .y(y));
endmodule
