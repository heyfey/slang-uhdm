module ch35 (output logic [7:0] y);
  parameter P = 5;
  localparam C = 1;
  assign y = C ? P : 0;
endmodule
module tD35 (output logic [7:0] o1);
  ch35 u1 (.y(o1));
  defparam u1.P = 3;
endmodule
