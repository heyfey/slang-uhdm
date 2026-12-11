// always ff case in child twice
module child(input logic clk, input logic [1:0] s, output logic [3:0] q);
  always_ff @(posedge clk) begin
    case (s)
      2'd0: q <= 4'h1;
      2'd1: q <= 4'h2;
      default: q <= 4'h0;
    endcase
  end
endmodule
module top(input logic clk, input logic [1:0] s, output logic [3:0] q0, output logic [3:0] q1);
  child u0(.clk(clk), .s(s), .q(q0));
  child u1(.clk(clk), .s(~s), .q(q1));
endmodule
