module m;
   reg clk;
   always @ (posedge clk)
   if (clk) begin : \0escaped___name
      $finish;
   end : \0escaped___name
endmodule
