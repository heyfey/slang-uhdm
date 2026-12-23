module sub(input a, output b);
endmodule
module mid(input x);
  if (1) begin : g
    sub u(.a(gn), .b(gm));
  end
endmodule
module top;
  mid m0(.x(1'b0));
  mid m1(.x(1'b1));
endmodule
