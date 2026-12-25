module top(input logic e, d, output logic q);
  (* k *) always_latch if (e) q = d;
endmodule
