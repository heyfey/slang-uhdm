module t(input logic [7:0] a, output logic [7:0] y);
  enum {LO, HI} m [4];
  assign y = m[0];
endmodule
