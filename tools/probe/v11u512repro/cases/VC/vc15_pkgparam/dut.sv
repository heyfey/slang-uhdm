package p;
  parameter logic [3:0] P = {4'h1, 4'h2}[5:2];
endpackage
module top(); logic [3:0] v = p::P; endmodule
