module sub #(parameter real A = 1.0) (output logic [31:0] o);
  localparam real R = A * 2.0;
  assign o = 0;
endmodule
module dut (output logic [31:0] o1, o2);
  sub #(.A(1.25)) u1 (.o(o1));
  sub #(.A(1.5)) u2 (.o(o2));
endmodule
