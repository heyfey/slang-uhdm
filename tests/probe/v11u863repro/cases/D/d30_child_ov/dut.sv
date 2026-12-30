module ch30 (output logic [7:0] y);
  parameter P = 5;
  localparam C = 1;
  assign y = C ? P : 0;
endmodule
module tD30 (output logic [7:0] o1, o2);
  ch30 u1 (.y(o1));
  ch30 #(.P(9)) u2 (.y(o2));
endmodule
