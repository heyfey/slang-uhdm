module dut(input logic i, input logic j, output logic o);
  localparam real Q = 0.25;
  if (1) begin : g
    assign o = Q ? 1'b1 : 1'b0;
  end
endmodule
