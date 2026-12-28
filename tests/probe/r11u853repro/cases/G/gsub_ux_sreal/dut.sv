module sub;
  shortreal a;
  assign a = 'x;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u();
  end
endmodule
