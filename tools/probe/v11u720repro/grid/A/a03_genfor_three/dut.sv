package q;
  typedef logic [2:0] mid_t;
  typedef struct packed { logic v; logic [2:0] w; } pkt_t;
endpackage
interface chan import q::*; #(parameter int W = 2) (input logic clk);
  typedef logic [W-1:0] wide_t;
  typedef enum logic [1:0] { S0, S1 } alpha_t;
  wide_t wd;
  alpha_t st;
  mid_t mi;
  pkt_t pk;
endinterface
module top (input logic clk, output logic [1:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    chan #(.W(i + 2)) c (.clk(clk));
    assign o[i] = c.st;
  end
  if (1) begin : gi
    chan c1 (.clk(clk));
  end
endmodule
