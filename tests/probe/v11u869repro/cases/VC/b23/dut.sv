module sub;
  const reg rx = 1'b1;
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    sub u();
  end
endmodule
