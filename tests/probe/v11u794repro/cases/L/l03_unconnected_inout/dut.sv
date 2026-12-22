module c(input a, inout b, output o);
  assign o = a;
endmodule
module top;
  if (1) begin : g
    c u(.a(), .b(io), .o(oo));
  end
endmodule
