module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  if (1) begin : g
    assign y = p[x +: 2];
  end
endmodule
