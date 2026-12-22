// pass 784 grid Q: n01 instantiated twice with different array sizes
module sub #(parameter int N = 5) (input logic [3:0] a [N], output logic [7:0] o);
  wire [7:0] w = $high(a);
  assign o = w;
endmodule
module dut (input logic [3:0] x [5], input logic [3:0] y [3], output logic [7:0] o1, output logic [7:0] o2);
  sub u1 (.a(x), .o(o1));
  sub #(.N(3)) u2 (.a(y), .o(o2));
endmodule
