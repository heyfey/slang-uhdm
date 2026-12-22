module c #(parameter int W = 1) (input [W-1:0] a, output b);
  assign b = a[0];
endmodule
module top;
  for (genvar k = 1; k < 3; k++) begin : g
    c #(.W(k)) u(.a(x), .b(y));
  end
endmodule
