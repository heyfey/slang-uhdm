module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    assign #(iv:2:3) b = a;
  end
endmodule
