package p;
  parameter logic [7:0] A = 1;
  parameter logic [2:0] B = 3'h1;
endpackage
module ch #(parameter P = 0, parameter logic [7:0] T = 0) (output int o);
  assign o = P + T;
endmodule
interface ifc;
  import p::*;
  parameter IP = A;
  int v;
endinterface
module top(output int o0, output int o1, output int o2);
  import p::*;
  parameter logic [7:0] Q = A;
  parameter int R = B;
  ch #(.P(p::A), .T(p::B)) u0 (.o(o0));
  ch #(.P(B)) u1 (.o(o1));
  ifc i();
  if (1) begin : g
    localparam G = A;
    assign o2 = G;
  end
endmodule
