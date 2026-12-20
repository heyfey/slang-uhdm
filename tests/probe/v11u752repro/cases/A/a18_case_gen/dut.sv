module sub(input logic clk);
  logic [31:0] arr [4];
endmodule
module top #(parameter int K = 1)(input logic clk, output logic [3:0] o);
  sub u(.clk(clk));
  case (K)
    1: begin : g1 assign o = u.arr[1][3:0]; end
    default: begin : gd assign o = u.arr[0][3:0]; end
  endcase
endmodule
