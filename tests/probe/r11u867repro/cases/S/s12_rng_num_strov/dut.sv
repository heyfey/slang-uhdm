module sub #(parameter [3*8-1:0] p = 5) (input [4:0] i, output o);
  assign o = p[i];
endmodule

module top(input [4:0] i, output o);
  sub #(.p("xyz")) u(i, o);
endmodule
