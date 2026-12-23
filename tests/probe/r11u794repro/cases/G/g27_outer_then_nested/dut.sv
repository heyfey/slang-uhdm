module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
    if (1) begin : k
      sub w(.a(gm), .b(gk));
    end
  end
endmodule
