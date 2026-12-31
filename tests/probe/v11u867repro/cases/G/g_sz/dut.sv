module sub(output [15:0] o);
  parameter p = 1'b0;
  if (1) begin : g
    assign o = p;
  end
endmodule
module top(output [15:0] o);
  sub #(.p("AB")) u(o);
endmodule
