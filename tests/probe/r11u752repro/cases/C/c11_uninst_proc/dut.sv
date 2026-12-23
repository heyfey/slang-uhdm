module cnt (input logic clk, output logic [3:0] o);
  logic [3:0] f;
  always_ff @(posedge clk) f <= '0;
  assign o = f;
endmodule
module top (input logic clk, output logic [3:0] o);
  if (0) begin : g
    cnt u(.clk(clk), .o(o));
  end else begin : h
    assign o = 4'h1;
  end
endmodule
