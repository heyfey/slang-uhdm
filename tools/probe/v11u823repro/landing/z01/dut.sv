package pk;
  parameter int N = 5;
  class A #(parameter int W = $bits(logic [7:0]));
    logic [W-1:0] d;
  endclass
  class B #(parameter int W = $bits(bit [5:0]), parameter int V = $bits(reg [3:0][1:0]));
    bit [W-1:0] d;
    bit [V-1:0] e;
  endclass
  class C #(parameter int W = $bits(logic signed [7:0]), parameter int U = $bits(bit unsigned [2:0]));
    logic [W-1:0] d;
  endclass
  class D #(parameter int W = $bits(logic), parameter int X = $bits(int), parameter int Y = $bits(byte));
    logic [W:0] d;
  endclass
  class E #(parameter int W = $bits(logic [7:1]) + 1);
    localparam int L = $bits(bit [0:6]);
    logic [W-1:0] d;
  endclass
endpackage
module top(output logic [7:0] o);
  import pk::*;
  class F #(parameter int W = $bits(reg [11:4]));
    reg [W-1:0] d;
  endclass
  A a;
  B #(.V(3)) b;
  C c;
  D d;
  E e;
  F f;
  localparam int M = $bits(logic [7:0]);
  assign o = M[7:0];
endmodule
