typedef enum logic [2:0] {A0, A1, A2} ae_e;
module dut #(parameter type PT = ae_e) (output logic [2:0] y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1];
endmodule
