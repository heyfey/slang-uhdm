module mD_d19 (output logic [7:0] o);
  localparam C = 1;
  parameter Q = 5;
  parameter P = Q;
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
