module child #(parameter real Q = 0.25) (output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
module dut(output logic o1);
  child u1 (.o(o1));
endmodule
