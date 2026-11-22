package p;
  parameter logic [7:0] T [3] = '{0: 8'h1, 2'd2: 8'h2, default: 8'h0};
endpackage
module top();
  logic [7:0] v = p::T[1];
endmodule
