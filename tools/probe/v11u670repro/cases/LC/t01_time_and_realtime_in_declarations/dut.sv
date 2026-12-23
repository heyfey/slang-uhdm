module top(input logic clk, output logic [7:0] o);
  time t;
  realtime rt;
  logic [$bits(t)-1:0] v;
  localparam int W = $bits(rt);
  logic [W-1:0] w;
  assign o = v[7:0] ^ w[7:0];
  always_ff @(posedge clk) begin
    v <= $bits(t) + $bits(rt);
    w <= W;
  end
endmodule
