typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
typedef struct packed { logic [3:0] k; } alt_s;
module leaf #(parameter type PT = pkt_s) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1][0];
endmodule
module mid #(parameter type MT = pkt_s) (output logic y);
  leaf #(.PT(MT)) u (.y(y));
endmodule
module dut (output logic y);
  mid #(.MT(alt_s)) m (.y(y));
endmodule
