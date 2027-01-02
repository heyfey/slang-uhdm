module top(input a, input [3:0] d, output b);
  if (1) begin : g
    assign #d b = a;
  end
endmodule
