module leaf #(parameter int X = 0) (output int o);
  assign o = X;
endmodule
module dut #(parameter int A = 3, parameter int B = 0) (output int o);
  localparam int P = A <-> B;
  leaf #(.X(P)) u (.o(o));
endmodule
