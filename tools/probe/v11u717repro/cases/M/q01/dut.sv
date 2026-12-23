package pa;
  function automatic int unsigned iw(input int unsigned n);
    if (n > 32'd1) return unsigned'($clog2(n));
    else return 32'd1;
  endfunction
  function automatic int unsigned unused_f(input int unsigned n);
    return n + 32'd1;
  endfunction
endpackage
package pb;
  function automatic int unsigned mx(input int unsigned a, input int unsigned b);
    return (a > b) ? a : b;
  endfunction
endpackage
import pa::iw;
import pa::unused_f;
import pb::mx;
typedef struct packed { logic [3:0] id; logic [31:0] addr; } ar_t;
typedef struct packed { ar_t ar; logic v; } req_t;
module ch #(parameter int unsigned DW = 64) (
  input logic clk, input req_t d, input logic [31:0] w,
  output logic [31:0] a0, a1, a2, a3, a4, a5);
  localparam int unsigned SW = DW / 8;
  req_t q [2];
  always_ff @(posedge clk) begin q[0] <= d; q[1] <= q[0]; end
  assign a4 = w[iw(SW)-1:0];
  assign a5 = q[1].ar.addr[mx(SW, 4)-1:0];
  for (genvar t = 0; t < 2; t++) begin : g
    logic [31:0] m0, m1, m2, m3;
    always_comb begin
      m0 = q[t].ar.addr[iw(SW)-1:0];
      m1 = q[t].ar.addr[31 -: iw(SW)];
      m2 = q[t].ar.addr[iw(SW) +: 2];
      m3 = q[t].ar.addr[iw(mx(SW, 2))];
    end
  end
  assign a0 = g[0].m0;
  assign a1 = g[1].m1;
  assign a2 = g[0].m2;
  assign a3 = g[1].m3;
endmodule
module top (input logic clk, input req_t d, input logic [31:0] w,
  output logic [31:0] x [6], output logic [31:0] y [6]);
  ch c0 (.clk(clk), .d(d), .w(w), .a0(x[0]), .a1(x[1]), .a2(x[2]), .a3(x[3]), .a4(x[4]), .a5(x[5]));
  ch #(.DW(128)) c1 (.clk(clk), .d(d), .w(w), .a0(y[0]), .a1(y[1]), .a2(y[2]), .a3(y[3]), .a4(y[4]), .a5(y[5]));
endmodule
