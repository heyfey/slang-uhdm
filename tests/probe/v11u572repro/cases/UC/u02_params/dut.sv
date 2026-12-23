// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic [31:0] out);
  localparam logic [3:0] A = 4'h5;
  localparam logic [3:0] B = 4'h3;
  assign out = $unsigned({A, B});
endmodule
