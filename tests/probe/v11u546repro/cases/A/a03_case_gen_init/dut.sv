module dut #(parameter int M = 1)(input clk, input [7:0] d, output [7:0] q);
  case (M)
    0: begin : g0 assign q = d; end
    1: begin : g1
      reg [7:0] r = 8'h3c;
      always @(posedge clk) r <= d;
      assign q = r;
    end
  endcase
endmodule
