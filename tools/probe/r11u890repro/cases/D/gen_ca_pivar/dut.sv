module top(input a, output b);
  integer iv;
  if (1) begin : g
    assign #(iv) b = a;
  end
endmodule
