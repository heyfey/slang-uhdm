module sub(input a, output b);
endmodule
module top;
  if (1) begin : g
    sub u(.a(gn), .b(gm));
    assign gn = 1'b0;
  end
endmodule
