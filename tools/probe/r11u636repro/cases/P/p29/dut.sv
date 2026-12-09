package pk;
  parameter int unsigned A = 4;
endpackage
module dut #(parameter int unsigned B = 8) (output logic [31:0] o);
  if (1) begin : g
    localparam int unsigned W = $clog2(B / pk::A);
    assign o = W;
  end
endmodule
