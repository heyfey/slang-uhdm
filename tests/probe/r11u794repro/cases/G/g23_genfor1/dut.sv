module sub(input a, output b);
endmodule
module top;
  for (genvar i = 0; i < 1; i++) begin : g
    sub u(.a(gn), .b(gm));
  end
endmodule
