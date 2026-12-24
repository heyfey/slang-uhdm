package cp;
  typedef struct packed { logic [3:0] a; logic b; } req_t;
  parameter int DW = 6;
endpackage
interface chan #(parameter type T = logic [7:0]) ();
  T data;
  logic vld;
  function automatic logic fire();
    return vld;
  endfunction
  modport m (output data, output vld, import fire);
  modport s (input data, input vld, import fire);
endinterface
module never_c #(parameter type T, parameter int D = cp::DW) (
  chan.s i, output logic [D-1:0] y, output logic f);
  import cp::*;
  localparam int L = D + 1;
  logic [L-1:0] acc;
  assign f = i.fire();
  assign y = i.vld ? D'(i.data) : '0;
  always_comb acc = {i.vld, y};
endmodule
module never_d #(parameter int Z) (chan i, input logic e, output logic g);
  assign g = e & i.vld;
endmodule
module leaf (chan.s i, output logic g);
  assign g = i.vld;
endmodule
module top(output logic g, output logic h);
  chan c0 ();
  chan #(.T(cp::req_t)) c1 ();
  assign c0.vld = 1'b1;
  assign c0.data = 8'h3;
  assign c1.vld = 1'b0;
  assign c1.data = '0;
  leaf l0 (.i(c0), .g(g));
  leaf l1 (.i(c1), .g(h));
  if (0) begin : off
    never_d #(.Z(1)) n (.i(c0), .e(1'b1), .g());
  end
endmodule
