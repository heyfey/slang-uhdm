package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  logic [((B == pk::A) ? 1 : 2):0] v;
  assign o = v;
endmodule
