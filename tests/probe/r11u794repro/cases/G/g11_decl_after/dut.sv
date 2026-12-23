module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
    wire d;
  end
endmodule
