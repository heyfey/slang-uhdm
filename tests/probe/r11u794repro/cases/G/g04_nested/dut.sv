module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    if (1) begin : k
      sub u(.a(gn), .b(gm));
    end
  end
endmodule
