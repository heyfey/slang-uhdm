module c2 #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y);
  if (1) begin : k
    assign y = (N)'(a);
  end
endmodule
module c1 #(parameter int N = 4)(input logic [7:0] a, output logic [3:0] y);
  c2 #(.N(N)) u(.a(a), .y(y));
endmodule
module top(input logic [7:0] a, output logic [3:0] y);
  c1 #(.N(3)) u(.a(a), .y(y));
endmodule
