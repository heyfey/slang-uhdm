module dut (output logic [3:0] o);
  localparam S = 2;
  enum logic [3:0] { C = S, D } e1;
  assign o = C;
endmodule
