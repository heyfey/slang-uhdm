module sub(input a, output b);
endmodule
`default_nettype tri
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
  end
endmodule
`default_nettype wire
