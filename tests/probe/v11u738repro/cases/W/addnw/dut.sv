module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [3:0] C = 4'd15) (output logic o);
  leaf #(.U(C + 5'd1 == 5'd0)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(4'd3)) m1 (.o(b));
endmodule
