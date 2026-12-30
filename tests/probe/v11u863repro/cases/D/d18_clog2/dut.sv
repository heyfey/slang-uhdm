module mD_d18 (output logic [7:0] o);
  localparam C = 1;
  parameter P = $clog2(32);
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
