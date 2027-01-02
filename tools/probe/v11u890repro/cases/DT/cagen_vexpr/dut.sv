module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    assign #(iv+1) b = a;
  end
endmodule
