module top(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] PX = 8'd1;
  if (1) begin : g
    assign o = (PX == 8'd1) ? 8'd3 : 8'd4;
  end
endmodule
