module sub (input logic [3:0] a, output logic [3:0] y);
  if (1) begin : g
    logic [3:0] a;
    assign a = 4'h1;
  end
  assign y = a;
endmodule
module top (input logic [3:0] a, output logic [3:0] y);
  sub s(.a(a), .y(y));
endmodule
