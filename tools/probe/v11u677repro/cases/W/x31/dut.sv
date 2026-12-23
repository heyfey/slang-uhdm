module m #(parameter [7:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o);
  m u(.o(o));
  defparam u.P = {4'b1???, 4'h0};
endmodule
