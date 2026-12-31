module top;
  parameter Z = 1;
  parameter S = "ab";
  parameter R = 1.5;
  parameter B01 = S;
  parameter B11 = Z ? S : "cd";
  parameter C01 = R;
  parameter C11 = Z ? R : 2.5;
endmodule
