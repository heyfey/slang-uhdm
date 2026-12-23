// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter byte P = 2'b11;
  parameter bit [7:0] Q = 2'b11;
  parameter logic [7:0] R = 2'b11;
  parameter reg [7:0] S = 4'h3;
  assign o = 1'b0;
endmodule
