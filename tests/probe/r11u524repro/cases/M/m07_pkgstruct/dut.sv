package pkg;
  typedef struct packed { logic [3:0] tag; logic [1:0] sz; } req_t;
endpackage
module inner #(parameter type T = logic) (input logic clk, input T d, output logic [1:0] sz);
  typedef struct packed { T req; logic valid; } x_t;
  x_t s;
  always_ff @(posedge clk) s <= '{req: d, valid: 1'b1};
  assign sz = s.req.sz;
endmodule
module dut(input logic clk, input pkg::req_t d, output logic [1:0] sz);
  inner #(.T(pkg::req_t)) i1 (.clk(clk), .d(d), .sz(sz));
endmodule
