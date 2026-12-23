module sub(input a, output b);
endmodule
module top;
  if (0) begin : g
  end else begin : h
    sub u(.a(gn), .b(gm));
  end
endmodule
