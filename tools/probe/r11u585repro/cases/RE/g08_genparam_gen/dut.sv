module dut (output logic [7:0] o);
  if (1) begin : g
    localparam real R = 1.25;
    assign o = R;
  end
endmodule
