module child #(parameter W = 4'h4) ();
endmodule
module top;
  if (1) begin : g
    child #(.W(6'd9)) u();
  end
endmodule
