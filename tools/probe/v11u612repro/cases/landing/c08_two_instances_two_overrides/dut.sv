module leaf #(parameter int A = 1, parameter int B = 1) (output logic o);
  localparam bit EQ = (A === B);
  assign o = EQ;
endmodule
module dut (output logic o, o2);
  leaf #(.A(2), .B(2)) u1 (.o(o));
  leaf #(.A(2), .B(3)) u2 (.o(o2));
endmodule
