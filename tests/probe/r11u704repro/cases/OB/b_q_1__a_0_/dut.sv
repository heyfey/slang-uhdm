package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
  typedef struct packed { logic [1:0][7:0] a; logic v; } ar_t;
endpackage
module ext #(parameter int W = 1) (input logic [W-1:0] in_i, output logic [31:0] out_o);
  assign out_o = 32'(in_i);
endmodule
module top (input p_pkg::kd_t [1:0] v, input p_pkg::kd_t s, input p_pkg::ar_t r, input p_pkg::ar_t [1:0] q, output logic [31:0] o);
  ext #(.W($bits(q[1].a[0]))) u (.in_i('0), .out_o(o));
endmodule
