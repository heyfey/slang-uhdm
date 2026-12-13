package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
  typedef struct packed { logic [1:0] a; } in_t;
  typedef struct packed { in_t data; logic valid; } nd_t;
endpackage
module ext #(parameter int W = 1) (input logic [W-1:0] in_i, output logic [31:0] out_o);
  assign out_o = 32'(in_i);
endmodule
module top import p_pkg::*; (input kd_t [1:0] d, output logic [1:0][31:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    ext #(.W($bits(d[k].data))) u (.in_i(16'(0)), .out_o(o[k]));
  end
endmodule
