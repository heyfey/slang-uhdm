module fifo (input logic clk, input logic [7:0] d, output logic [7:0] q, output logic empty_o);
  logic fifo_empty;
  logic [7:0] st;
  assign fifo_empty = (st == '0);
  assign empty_o = fifo_empty;
  always_ff @(posedge clk) st <= d;
  assign q = st;
endmodule
module mid (input logic clk, input logic [7:0] d, output logic [7:0] q, output logic e, output logic [3:0] t);
  logic fifo_empty;
  logic w;
  fifo u_fifo (.clk(clk), .d(d), .q(q), .empty_o(fifo_empty));
  assign e = fifo_empty;
  if (1) begin : g1
    logic a1;
    logic b1;
    if (1) begin : g2
      logic a2;
      assign b1 = d[3];
      if (1) begin : g3
        assign a2 = d[0];
        assign a1 = d[1];
        assign w  = d[2];
      end
      assign t[0] = a2;
    end
    assign t[1] = a1;
    assign t[2] = b1;
  end
  assign t[3] = w;
endmodule
module top (input logic clk, input logic [7:0] d, output logic [7:0] qa, qb, output logic ea, eb, output logic [3:0] ta, tb);
  mid u_a (.clk(clk), .d(d), .q(qa), .e(ea), .t(ta));
  mid u_b (.clk(clk), .d(~d), .q(qb), .e(eb), .t(tb));
endmodule
