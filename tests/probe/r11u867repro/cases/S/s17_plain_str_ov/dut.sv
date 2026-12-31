module sub #(parameter p = "abc") (input [4:0] i, output o);
  assign o = p[i];
endmodule

module top(input [4:0] i, output o);
  sub #(.p("xyz")) u(i, o);
endmodule
