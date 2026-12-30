module M(input logic a, output logic b);
endmodule
module top;
  logic [1:0] a;
  logic [1:0] b;
  if (1) begin : g
    M m [1:0] (.*);
  end
endmodule
