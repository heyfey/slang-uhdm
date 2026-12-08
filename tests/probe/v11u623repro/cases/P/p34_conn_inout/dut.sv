module sub(inout wire [3:0] x); endmodule
module top(inout wire [127:0] a_i);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u(.x(a_i[q+1 +: 4]));
  end
endmodule
