module top(output logic [7:0] out);
  const int value = 3;
  assign out[3:0] = value;
  assign out[7:4] = 4'h0;
endmodule
