module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  if (1) begin : g
    assign #(iv,wn) b = a;
  end
endmodule
