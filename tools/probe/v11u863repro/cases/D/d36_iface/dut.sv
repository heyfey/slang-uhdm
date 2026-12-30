interface if36;
  parameter P = 5;
  localparam C = 1;
  logic [7:0] y;
  assign y = C ? P : 0;
endinterface
module mD36 (output logic [7:0] o);
  if36 u();
  assign o = 8'd0;
endmodule
