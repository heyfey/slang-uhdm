module dut #(parameter int PN = 2) (output logic o);
  if (1) begin : g
    localparam Z = 4'd1 << 3;
    logic [63:0] w;
    assign w = Z;
  end
endmodule
