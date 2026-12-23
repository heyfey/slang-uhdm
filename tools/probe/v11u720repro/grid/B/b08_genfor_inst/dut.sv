interface lnk #(parameter int N = 1) (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t box [0:N];
  msg_t cup [N+1];
endinterface
module top (input logic clk, output logic o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    lnk #(.N(i)) l (.clk(clk));
    assign o[i] = clk;
  end
endmodule
