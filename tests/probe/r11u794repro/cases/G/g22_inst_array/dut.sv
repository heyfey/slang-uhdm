module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u[1:0](.a(gn), .b(gm));
  end
endmodule
