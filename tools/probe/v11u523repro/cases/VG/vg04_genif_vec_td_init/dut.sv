typedef logic [3:0] nib_t;
module top(input logic clk, input logic [3:0] d, output logic [7:0] o);
  if (1) begin : g
    nib_t [1:0] r = '0;
    always_ff @(posedge clk) r <= {r[0], d};
    assign o = r;
  end
endmodule
