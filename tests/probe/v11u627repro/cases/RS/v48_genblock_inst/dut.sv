typedef struct packed { logic [1:0] hdr; logic [2:0] pay; } pkt_s;
module leaf #(parameter type PT = pkt_s) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1][0];
endmodule
module dut (output logic [1:0] y);
  for (genvar g = 0; g < 2; g++) begin : gl
    leaf u (.y(y[g]));
  end
endmodule
