module sub(input enum logic [1:0] {A, B} p);
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.p());
  end
endmodule
