module m (output .p(r[3:0]));
logic [7:0] r;
if (1) begin : gb
  initial $display(r);
end
endmodule
