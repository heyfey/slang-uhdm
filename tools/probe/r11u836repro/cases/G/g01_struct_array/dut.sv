module t(input logic d, output logic q);
  struct {
    logic x;
  } k [1:0];
  assign q = d;
endmodule
