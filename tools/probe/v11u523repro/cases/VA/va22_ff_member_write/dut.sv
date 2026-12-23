typedef struct packed { logic [1:0] a; logic b; } s3_t;
module top(input logic clk, input logic [2:0] d, output logic [5:0] o);
  s3_t [1:0] r [4];
  always_ff @(posedge clk) begin
    r[d[1:0]][d[2]].a <= d[1:0];
    r[d[1:0]][d[2]].b <= d[2];
  end
  assign o = r[2];
endmodule
