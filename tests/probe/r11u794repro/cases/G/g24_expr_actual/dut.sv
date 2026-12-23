module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn & gk), .b(gm));
  end
endmodule
