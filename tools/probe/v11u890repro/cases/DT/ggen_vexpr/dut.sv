module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    not #(iv+1) n (b, a);
  end
endmodule
