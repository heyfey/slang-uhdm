module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(gn, gm);
  end
endmodule
