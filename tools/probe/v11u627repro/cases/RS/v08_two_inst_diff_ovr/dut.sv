typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
typedef struct packed { logic [6:0] wide; } big_s;
module leaf #(parameter type PT = pkt_s) (output logic y);
  PT [2:0] bus;
  assign bus = '1;
  assign y = bus[0][0];
endmodule
module dut (output logic y1, output logic y2);
  leaf #(.PT(big_s)) u1 (.y(y1));
  leaf u2 (.y(y2));
endmodule
