module child #(parameter W = 4'h4) ();
endmodule
module tgt ();
endmodule
module top;
  tgt t();
  bind tgt child #(.W(6'd9)) b();
endmodule
