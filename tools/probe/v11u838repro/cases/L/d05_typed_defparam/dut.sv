module sub(output logic [31:0] o);
  parameter logic [7:0] P = 5;
  assign o = P;
endmodule
module top(output logic [31:0] o);
  sub u(.o(o));
  defparam u.P = 9;
endmodule
