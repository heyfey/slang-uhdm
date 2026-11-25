module c #(parameter int W = 3) (input logic [W:-2] a, output logic [W:-2] b);
  logic [W:-2] r;
  assign r = a;
  assign b = r;
endmodule
module dut (input logic [7:0] a, output logic [7:0] b, output logic [5:0] e);
  c #(.W(5)) u1 (.a(a), .b(b));
  c u2 (.a(a[5:0]), .b(e));
endmodule
