module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
    sub w(.a(gm), .b(gk));
  end
endmodule
