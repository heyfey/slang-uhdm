module top(output logic [3:0] out, output logic [7:0] o2);
  int value = 20;
  assign out = value;
  assign o2 = value;
endmodule
