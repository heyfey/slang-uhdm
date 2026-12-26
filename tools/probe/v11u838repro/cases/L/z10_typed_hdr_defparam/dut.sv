module sub #(parameter logic [7:0] P = 5)(output logic [31:0] o);
  assign o = P;
endmodule
module top(output logic [31:0] o);
  sub u(.o(o));
  defparam u.P = 9;
endmodule
