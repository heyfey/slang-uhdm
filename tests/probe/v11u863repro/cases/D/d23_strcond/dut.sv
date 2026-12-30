module mD_d23 (output logic [7:0] o);
  parameter S = "ab";
  parameter P = 5;
  logic [7:0] y;
  assign y = (S == "ab") ? P : 0;
  assign o = 8'd0;
endmodule
