module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.b(gm), .a(gn));
  end
endmodule
