module pk (output y, input p, input q);
  assign y = p & q;
endmodule
module dut_top;
  wire w0, w1, w2;
  pk u1 ((* keep *) w0, w1, w2);
endmodule
