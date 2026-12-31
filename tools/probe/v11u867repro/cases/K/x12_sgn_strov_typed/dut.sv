module sub();
  parameter signed [3:0] p = 1'b0;
  if (p == 2) begin : g
    wire w;
  end
endmodule
module top();
  sub #(.p("AB")) u();
endmodule
