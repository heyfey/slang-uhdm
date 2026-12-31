`define DEF 1'b0
module sub();
  parameter p = `DEF;
  if (p == "AB") begin : g
    wire w;
  end
endmodule
module top();
  sub #(.p("AB")) u();
endmodule
