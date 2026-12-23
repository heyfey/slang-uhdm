module top (input logic [31:0] a, output logic [31:0] o2);
  if (1) begin : gb
    assign o2 = 1'b1 ? (32'd2 & 32'd3) : '0;
  end
endmodule
