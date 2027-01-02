module top(input a, output b);
  parameter real RP = 1.5;
  if (1) begin : g
    assign #(RP) b = a;
  end
endmodule
