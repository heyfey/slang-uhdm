`define checkh(gotv,expv) do if ((gotv) !== (expv)) begin $write("%0d", `__LINE__, (gotv)); $stop; end while(0);
module m;
  initial begin
      `checkh (4'd4, 1'b0);
  end
endmodule
