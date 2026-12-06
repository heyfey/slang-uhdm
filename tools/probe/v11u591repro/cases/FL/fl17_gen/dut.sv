module dut(output logic o);
  localparam real P = 1.0e10;
  realtime a;
  if (1) begin : g
    assign a = P;
  end
  assign o = 1'b0;
endmodule
