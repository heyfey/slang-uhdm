module pk (output y, input p, input q);
  assign y = p & q;
endmodule
module dut_top;
  wire w1, w2;
  pk #(1) u1 ((* keep *) nz, w1, w2);
endmodule
