module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    and a1(gk, 1'b0, 1'b1);
    sub u(.a(gn), .b(gm));
  end
endmodule
