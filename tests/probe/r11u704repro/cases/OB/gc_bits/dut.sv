package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
endpackage
module ext #(parameter int W = 1) (input logic [W-1:0] in_i, output logic [31:0] out_o);
  assign out_o = 32'(in_i);
endmodule
module top #(parameter int N = 2) (input p_pkg::kd_t [N-1:0] d, output logic [N-1:0][31:0] o);
  for (genvar k = 0; k < N; k++) begin : g
    ext #(.W($bits(d[k].data))) u (.in_i(d[k].data), .out_o(o[k]));
  end
endmodule
