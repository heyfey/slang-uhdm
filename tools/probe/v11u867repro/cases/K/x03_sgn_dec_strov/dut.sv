module sub();
  parameter signed p = 0;
  if (p == "AB") begin : g
    wire w;
  end
endmodule
module top();
  sub #(.p("AB")) u();
endmodule
