module dut (output logic [7:0] o);
  localparam real R = 1.25;
  if (1) begin : g
    assign o = R;
  end
endmodule
