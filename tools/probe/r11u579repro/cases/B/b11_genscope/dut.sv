module dut (output logic [15:0] o);
  localparam logic [1:0][15:0] P = '{16'd1, 16'd2};
  if (1) begin : g
    assign o = P[0];
  end
endmodule
