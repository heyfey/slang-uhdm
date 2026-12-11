module m #(parameter [7:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  m #(.P({4'b1??0, {2{2'b01}}})) u(.o(o));
endmodule
