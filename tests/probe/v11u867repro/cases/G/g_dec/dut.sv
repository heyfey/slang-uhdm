module sub(output [15:0] o);
  parameter p = 5;
  if (1) begin : g
    assign o = p;
  end
endmodule
module top(output [15:0] o);
  sub #(.p("AB")) u(o);
endmodule
