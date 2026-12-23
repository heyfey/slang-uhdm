package pk;
  typedef struct packed { logic [3:0] k; logic m; } alt_s;
endpackage
typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
module leaf #(parameter type PT = pkt_s) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1][0];
endmodule
module dut (output logic y);
  leaf #(.PT(pk::alt_s)) u1 (.y(y));
endmodule
