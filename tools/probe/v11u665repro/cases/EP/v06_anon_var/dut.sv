module dut (output logic [3:0] o);
  localparam S = 2;
  enum logic [3:0] { C = S - 1, D } v;
  assign v = C;
  assign o = v;
endmodule
