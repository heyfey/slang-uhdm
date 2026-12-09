module child #(parameter real Q = 0.25) (output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
module dut(output logic o1, o2);
  child #(.Q(0.5)) u1 (.o(o1));
  child #(.Q(0.0)) u2 (.o(o2));
endmodule
