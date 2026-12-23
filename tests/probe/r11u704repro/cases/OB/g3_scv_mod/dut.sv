package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
  typedef struct packed { logic [1:0] a; } in_t;
  typedef struct packed { in_t data; logic valid; } nd_t;
endpackage
module ext #(parameter int W = 1) (input logic [W-1:0] in_i, output logic [31:0] out_o);
  assign out_o = 32'(in_i);
endmodule
module top (input p_pkg::kd_t [1:0] d, output logic [1:0][31:0] o);
  p_pkg::kd_t [1:0] v;
  assign v = d;
  ext #(.W($bits(v[0].data))) u (.in_i(16'(0)), .out_o(o[0]));
  assign o[1] = 0;
endmodule
