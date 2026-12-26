// variables with an initializer, read whole on the right side of an
// assignment, written or not by a process
module top (input logic clk, input logic [7:0] d, output logic [31:0] o0, o1, o2,
            o3, o4, o5, o6, o7);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
  int v_lit = 5;
  int v_expr = 3 + 4;
  int v_call = $clog2(37);
  logic [7:0] v_cast = 8'(300);
  logic [7:0] v_cat = {4'd3, 4'd9};
  st_t v_pat = '{a: 4'd1, b: 4'd2};
  int v_wr = 11;
  int v_wr2 = 12;
  logic [7:0] v_ff = 8'h10;
  int v_none;
  always_ff @(posedge clk) v_ff <= d;
  always_comb v_wr2 = d;
  initial v_wr = 13;
  assign o0 = v_lit;
  assign o1 = v_expr;
  assign o2 = v_call;
  assign o3 = v_cast;
  assign o4 = v_cat;
  assign o5 = v_pat;
  assign o6 = v_wr;
  assign o7 = v_ff + v_wr2 + v_none;
  if (1) begin : g
    int gv = 21;
    logic [31:0] w;
    assign w = gv;
  end
endmodule
