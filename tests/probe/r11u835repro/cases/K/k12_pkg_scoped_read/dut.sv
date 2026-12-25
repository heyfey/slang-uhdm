package pkg;
  const int value = 3;
endpackage
module top(output logic [3:0] out);
  assign out = pkg::value;
endmodule
