package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  localparam int unsigned W = (B == pk::A) ? (B == pk::A) : 2;
  assign o = W;
endmodule
