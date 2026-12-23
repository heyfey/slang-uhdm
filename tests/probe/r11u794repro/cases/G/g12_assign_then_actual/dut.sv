module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    assign gn = 1'b0;
    sub u(.a(gn), .b(gm));
  end
endmodule
