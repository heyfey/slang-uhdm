package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  logic [$clog2(B / pk::A):0] v;
  assign o = v;
endmodule
