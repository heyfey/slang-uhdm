module child #(parameter real p = 1.0/0.0) (output real o);
  assign o = p;
endmodule
module top(output real o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    child u(.o(o[i]));
  end
endmodule
