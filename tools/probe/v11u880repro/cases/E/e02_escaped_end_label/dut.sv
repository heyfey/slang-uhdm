module m;
   reg clk;
   always @ (posedge clk)
   if (clk) begin : \plain___name
      $finish;
   end : \plain___name
endmodule
