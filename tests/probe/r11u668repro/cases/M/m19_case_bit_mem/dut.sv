module top #(parameter P = 0, parameter W = 8, parameter D = 4) (input logic clk, input logic [1:0] a, input logic [W-1:0] din, output logic [W-1:0] dout);
  case (P)
    1: begin : g0
      assign dout = din;
    end
    default: begin : g1
      bit [W-1:0] RAM [D-1:0];
      always @(posedge clk) RAM[a] <= din;
      assign dout = RAM[a];
    end
  endcase
endmodule
