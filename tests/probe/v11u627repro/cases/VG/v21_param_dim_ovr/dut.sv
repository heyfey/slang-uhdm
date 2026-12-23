typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
module leaf #(parameter int N = 2, parameter type PT = pkt_s) (output logic y);
  PT [N-1:0] bus;
  assign bus = '0;
  assign y = bus[N-1][0];
endmodule
module dut (output logic y);
  leaf #(.N(5)) u (.y(y));
endmodule
