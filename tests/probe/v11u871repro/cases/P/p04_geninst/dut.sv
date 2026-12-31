module sub;
  parameter W = 5;
  parameter Z = 1;
  parameter A = W + 1;
  parameter B = A;
  parameter C = Z ? W : 3;
  logic [W + 'd2 : 0] s;
endmodule
module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    sub u();
    sub #(.W(g + 1)) v();
  end
  if (1) begin : gi
    sub w();
  end
endmodule
