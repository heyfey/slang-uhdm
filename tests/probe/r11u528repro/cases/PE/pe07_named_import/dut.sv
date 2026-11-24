package p;
  parameter logic [3:0][7:0] T = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
package r;
  parameter logic [1:0][3:0] U = {4'h5, 4'h6};
endpackage
module top(output logic [7:0] a, output logic [3:0] b);
  import p::T;
  assign a = T[0];
  assign b = r::U[1];
endmodule
