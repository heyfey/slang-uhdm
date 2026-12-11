module top #(parameter bit EN = 1'b1) (input logic clk, input logic [7:0] x, output logic [7:0] o, output logic [7:0] q, output logic [3:0] r);
  if (EN) begin : g
    logic [7:0] v;
    logic [7:0] u;
    logic [1:0][3:0] m;
    always_ff @(posedge clk) begin
      v[4 +: 4] <= x[3:0];
      v[3 -: 4] <= x[7:4];
    end
    always_comb begin
      u = v;
      u[0] = x[1];
      m = '0;
      m[1][2] = x[0];
    end
    assign o = v;
    assign q = u;
    assign r = m[1];
  end
endmodule
