module mD_d15 (output logic [7:0] o);
  localparam C = 1;
  parameter integer P = 5;
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
