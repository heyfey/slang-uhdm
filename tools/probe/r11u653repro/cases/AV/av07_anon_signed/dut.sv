module top(output logic [7:0] w);
  enum logic signed [7:0] { A = 8'sh7f, B = 8'sd3 } e;
  assign e = B;
  assign w = e;
endmodule
