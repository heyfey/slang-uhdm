module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
    and a1(gk, 1'b0, 1'b1);
  end
endmodule
