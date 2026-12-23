interface bus #(parameter int D = 8);
  logic [$clog2(D):0] d;
endinterface
module dut (input logic [3:0] a, output logic [3:0] b);
  bus #(.D(16)) u();
  assign u.d = {1'b0, a};
  assign b = u.d[3:0];
endmodule
