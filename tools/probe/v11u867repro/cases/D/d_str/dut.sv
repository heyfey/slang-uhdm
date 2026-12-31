module sub();
  parameter p = "x";
  if (p == "AB") begin : g
    wire w;
  end
endmodule
module top();
  sub u();
  defparam u.p = "AB";
endmodule
