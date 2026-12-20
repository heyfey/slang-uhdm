module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  if (1) begin : g
    if (1) begin : h
      assign o = u.arr[3][3:0];
    end
  end
endmodule
