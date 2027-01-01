module cm #(parameter W = 1, V = 2, Z = 3) (output y, input p, input q);
  assign y = p & q;
endmodule
module dut_top;
  wire w1, w2, w3;
  cm u1 (nz, w1, w2), u2 (.y(w3), .p(w1), .q(w2));
endmodule
