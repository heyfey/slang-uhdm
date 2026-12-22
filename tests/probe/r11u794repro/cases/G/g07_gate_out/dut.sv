module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    and a1(gn, gm, 1'b1);
  end
endmodule
