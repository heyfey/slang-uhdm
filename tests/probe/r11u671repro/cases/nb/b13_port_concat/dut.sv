module dut (input logic [7:0] a, output logic [8:0] o);
  if (1) begin : g
    wire [8:0] w = {1'b0, a};
    assign o = w;
  end
endmodule
