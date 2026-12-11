module m #(parameter [7:0] P = 8'h00) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o);
  m #(.P({4'b1???, 4'h0})) u(.o(o));
endmodule
