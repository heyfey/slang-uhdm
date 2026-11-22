module m #(parameter logic [3:0] P = 0)(); logic [3:0] v = P; endmodule
module top();
  m #(.P({4'h1, 4'h2}[5:2])) u();
endmodule
