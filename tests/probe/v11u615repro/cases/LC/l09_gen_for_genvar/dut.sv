module child #(parameter W = 4'h4) ();
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    child #(.W(i)) u();
  end
endmodule
