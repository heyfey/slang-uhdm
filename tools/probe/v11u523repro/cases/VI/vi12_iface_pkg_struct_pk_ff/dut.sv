package p;
  typedef struct packed { logic [3:0] data; logic last; } flit_t;
endpackage
interface ch_if #(parameter int CH = 2) (input logic clk);
  p::flit_t [CH-1:0] flit;
  logic [CH-1:0] vld;
endinterface
module top(input logic clk, input logic [4:0] d, output logic [9:0] o);
  ch_if #(.CH(2)) f(.clk(clk));
  always_ff @(posedge clk) begin
    f.flit[0] <= d;
    f.flit[1].data <= d[3:0];
    f.flit[1].last <= d[4];
  end
  assign o = f.flit;
endmodule
