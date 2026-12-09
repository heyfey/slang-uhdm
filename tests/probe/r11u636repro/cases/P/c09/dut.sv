package pk;
  parameter int unsigned A = 4;
endpackage
module sub #(parameter int unsigned B = 8) (output logic [31:0] o);
  localparam int unsigned W = (B == pk::A) ? 1 : 2;
  assign o = W;
endmodule
module dut(output logic [31:0] o1, o2);
  sub #(.B(4)) u1(.o(o1));
  sub u2(.o(o2));
endmodule
