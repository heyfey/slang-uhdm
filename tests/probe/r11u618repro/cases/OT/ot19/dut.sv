module child #(parameter real p = 1.0/0.0) (output real o);
  assign o = p;
endmodule
module top(output real o, output real o2);
  child u(.o(o));
  child u2(.o(o2));
endmodule
