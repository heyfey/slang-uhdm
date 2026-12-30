package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(input logic [5:0] i, output logic [5:0] o);
  if (1) begin : g
    wire [$bits(pkg::st_t)-1:0] w;
    assign w = i; assign o = w;
  end
endmodule
