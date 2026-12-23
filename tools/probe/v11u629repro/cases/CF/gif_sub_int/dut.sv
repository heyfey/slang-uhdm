module top;
  parameter int P = 200;
  parameter int Q = 3;
  parameter int W = 8;
  if (1) begin : g
    logic [16-1:0] o;
    assign o = 8'(P) - 8'd1;
  end
endmodule
