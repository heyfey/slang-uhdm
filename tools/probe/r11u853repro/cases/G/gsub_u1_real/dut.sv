module sub;
  real a;
  assign a = '1;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u();
  end
endmodule
