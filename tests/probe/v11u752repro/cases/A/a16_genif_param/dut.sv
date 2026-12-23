module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top #(parameter bit H = 1)(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  if (H) begin : g
    assign o = u.arr[2][3:0];
  end
endmodule
