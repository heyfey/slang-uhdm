// non-trigger hoisted child holds an assign and a net
module dut(input logic x, output wire a, output wire b);
  if (1) begin
    if (1) begin
      assign a = x;
    end
    if (1) begin
      wire t;
      assign t = ~x;
      assign b = t;
    end
  end
endmodule
