module mD_d04 (output logic [7:0] o);
  parameter W = 4;
  parameter P = 5;
  logic [7:0] y;
  assign y = (W > 2) ? P : 0;
  assign o = 8'd0;
endmodule
