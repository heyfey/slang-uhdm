module test(p);
   output p;
   assign q = 1;
   assign p = q;
endmodule
module main;
   wire q = 0;
   wire sig;
   test inst(sig);
   initial begin
      #1 if (q !== 1'b0) begin
	 $display("FAILED -- main.q == %b", q);
	 $finish;
      end
      if (sig !== 1'b1) begin
	 $display("FAILED -- main.test.q == %b", sig);
	 $finish;
      end
      $display("PASSED");
   end
endmodule
