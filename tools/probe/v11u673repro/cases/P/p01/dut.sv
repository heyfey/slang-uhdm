module top(output logic b, output logic c);
  assign b = type(int) == type(int);
  assign c = type(logic [3:0]) != type(bit [3:0]);
endmodule
