module top(input logic [7:0] a, output logic [7:0] o);
  localparam logic [7:0] PX = 8'd1;
  if (1) begin : g
    assign o = PX + 8'd1;
  end
endmodule
