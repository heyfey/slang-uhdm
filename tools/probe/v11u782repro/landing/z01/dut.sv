package p;
  localparam int K = 2;
  localparam int J = 1;
  localparam logic [3:0] W = 4'd3;
endpackage
package p2;
  localparam int N = 4;
endpackage
interface bus import p::*; #() (input logic clk);
  localparam int K = 3;
  logic [K-1:0] d;
  logic [J:0] e;
endinterface
module leaf import p::*; import p2::*; #(parameter int D = 1, parameter type T = logic)
    (input logic [7:0] a, output logic [3:0] r);
  localparam int K = 1;
  localparam logic [3:0] W = 4'd2;
  T t;
  assign r = a[K +: 4] ^ W ^ a[N +: 4] ^ {3'b0, a[D]};
endmodule
module mid import p::*; #(parameter int Q = 2) (input logic [7:0] a, output logic [3:0] r);
  logic [3:0] x [3];
  for (genvar g = 0; g < 3; g++) begin : gl
    leaf #(.D(g + J)) u (.a(a), .r(x[g]));
  end
  assign r = x[0] | x[1] | x[Q];
endmodule
module top(input logic clk, input logic [7:0] a, output logic [3:0] r, output logic [3:0] s);
  bus b0 (.clk(clk));
  bus b1 (.clk(clk));
  mid m0 (.a(a), .r(r));
  leaf #(.D(5), .T(logic [1:0])) l0 (.a(a), .r(s));
endmodule
