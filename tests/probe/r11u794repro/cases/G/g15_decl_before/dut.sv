module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    wire d;
    sub u(.a(gn), .b(gm));
  end
endmodule
