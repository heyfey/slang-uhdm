package pq;
  localparam int unsigned K = 2;
  typedef struct packed { logic [(3'd1 << K):0] hi; logic [(2'd2 << 1)-1:0] lo; } pair_t;
endpackage
interface bus_if #(parameter int N = 2) (input logic clk);
  logic [(4'd3 << N)-1:0] data;
  logic [7:0] mem [(3'd1 << 2)];
  if (N == 2) begin : g
    logic [70:0] wide;
    assign wide[62:0] = 31'd1 << 32;
    assign wide[70:63] = 8'd1 << 56;
  end
endinterface
module y02 (input logic clk, output logic [15:0] o);
  import pq::*;
  bus_if b0 (clk);
  bus_if #(3) b1 (clk);
  pair_t p;
  function automatic logic [(4'd1 << 3)-1:0] pick(input logic [(4'd1 << 3)-1:0] x);
    return x;
  endfunction
  if (1) begin : top
    logic [15:0] s;
    assign s[7:0] = 4'sd3 << 2;
    assign s[15:8] = -4'sd1 << 2;
    assign o = s;
  end
  always_comb p = '0;
endmodule
