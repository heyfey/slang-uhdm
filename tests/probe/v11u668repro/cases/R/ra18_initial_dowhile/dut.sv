module top(output int q);
  generate
    initial do begin q = q + 1; end while (q < 2);
  endgenerate
endmodule
