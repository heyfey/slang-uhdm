module sub #(parameter int K = 2) (input logic [K<<1:0] x, output logic o);
  assign o = x[0];
endmodule
module dut (input logic [9:0] a, output logic o1, o2);
  sub s0 (a[4:0], o1);
  if (1) begin : h
    sub #(.K(4)) s1 (a[8:0], o2);
  end
endmodule
