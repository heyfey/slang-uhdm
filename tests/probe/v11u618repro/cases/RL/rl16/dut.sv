module child #(parameter real P = 1.25 / 0.0) (output real o);
  assign o = P;
endmodule
module top(output real o);
  child u(.o(o));
endmodule
