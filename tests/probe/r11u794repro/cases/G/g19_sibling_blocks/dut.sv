module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
  end
  if (1) begin : h
    sub u(.a(gn), .b(gm));
  end
endmodule
