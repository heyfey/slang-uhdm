module child #(parameter logic [3:0] p = 10/0) (output real o);
  assign o = p;
endmodule
module top(output real o, output real o2);
  child u(.o(o));
  child #(.p(4'd3)) u2(.o(o2));
endmodule
