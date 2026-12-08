typedef enum logic [2:0] {A0, A1, A2} ae_e;
module leaf #(parameter type PT = logic [2:0]) (output logic [2:0] y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1];
endmodule
module dut (output logic [2:0] y);
  leaf #(.PT(ae_e)) u (.y(y));
endmodule
