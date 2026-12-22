module c(input a, output b);
  assign b = a;
endmodule
module top;
  if (0) begin : g
    c u(.a(x), .b(y));
  end
  else begin : h
    c v(.a(p), .b(q));
  end
endmodule
