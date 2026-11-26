// a non-trigger hoisted child holding a nested loop with gates
module dut(input logic [1:0] x, output wire a, output wire [1:0] b);
  if (1) begin
    if (1) begin
      not g1(a, x[0]);
    end
    if (1) begin
      for (genvar i = 0; i < 2; i++) begin
        not g2(b[i], x[i]);
      end
    end
  end
endmodule
