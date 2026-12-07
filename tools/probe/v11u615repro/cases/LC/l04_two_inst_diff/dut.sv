module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(4'd5)) u1();
  child #(.W('h6)) u2();
  child #(.W(12'd7)) u3();
  child u4();
endmodule
