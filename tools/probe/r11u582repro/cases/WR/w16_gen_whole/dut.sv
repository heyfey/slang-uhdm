module dut (output logic [31:0] o);
  if (1) begin : g
    localparam real R = 2.0;
    assign o = R;
  end
endmodule
