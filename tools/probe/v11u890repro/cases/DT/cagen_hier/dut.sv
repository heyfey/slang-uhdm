module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    assign #(top.iv) b = a;
  end
endmodule
