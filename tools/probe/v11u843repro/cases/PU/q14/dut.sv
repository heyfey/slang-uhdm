module leaf #(parameter X = 3'b000) (output [7:0] o);
  assign o = X;
endmodule
module top(output [7:0] o);
  leaf #(.X(~2'b01)) u (.o(o));
endmodule
