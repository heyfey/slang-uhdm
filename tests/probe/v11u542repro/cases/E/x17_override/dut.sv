module c #(parameter int D = 8) (input logic [$clog2(D):0] a, output logic [$clog2(D):0] b);
  logic [$clog2(D):0] w;
  assign w = a;
  assign b = w;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b, output logic [3:0] e);
  c #(.D(32)) u1 (.a(a), .b(b));
  c u2 (.a(a[3:0]), .b(e));
endmodule
