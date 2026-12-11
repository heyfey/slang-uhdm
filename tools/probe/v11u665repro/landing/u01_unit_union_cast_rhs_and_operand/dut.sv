typedef union packed { logic [7:0] u; logic signed [7:0] s; } u_t;
module top(input logic [7:0] a, output logic [7:0] o, output logic [7:0] p);
  assign o = u_t'(a);
  assign p = u_t'(a) + 8'd1;
endmodule
