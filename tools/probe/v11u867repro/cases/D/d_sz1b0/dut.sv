module sub();
  parameter p = 1'b0;
  if (p == "AB") begin : g
    wire w;
  end
endmodule
module top();
  sub u();
  defparam u.p = "AB";
endmodule
