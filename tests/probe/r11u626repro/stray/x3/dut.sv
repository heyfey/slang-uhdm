module top #(parameter int P = 1) (input logic [31:0] a, input logic [31:0] b, output logic [31:0] o2);
  logic [31:0] t;
  if (1) begin : gb
    assign t = P + a;
  end
  assign o2 = t;
endmodule
