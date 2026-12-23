module sub(input a, output b);
endmodule
module top;
  sub v(.a(gn), .b(gm));
  if (1) begin : g
    sub u(.a(gn), .b(gm));
  end
endmodule
