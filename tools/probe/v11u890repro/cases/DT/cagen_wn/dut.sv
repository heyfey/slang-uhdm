module top(input a, output b);
  wire [3:0] wn;
  if (1) begin : g
    assign #(wn) b = a;
  end
endmodule
