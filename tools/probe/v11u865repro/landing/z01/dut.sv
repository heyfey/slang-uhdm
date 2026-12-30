module leaf(output logic [5:0] y);
  parameter [5:0] P = 6'd9;
  logic [5:0] r;
  initial r = P;
  assign y = r;
endmodule
module top(output logic [5:0] y);
  leaf u(.y(y));
  defparam u.P = 6'o17;
endmodule
