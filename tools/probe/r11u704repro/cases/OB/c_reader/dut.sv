package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
  typedef struct packed { logic [1:0][7:0] a; logic v; } ar_t;
endpackage
module ext #(parameter int W = 1) (input logic [W-1:0] in_i, output logic [31:0] out_o);
  assign out_o = 32'(in_i);
endmodule
module ext2 #(parameter int W = 1) (input logic [W-1:0] in_i, output logic [31:0] out_o, output logic [31:0] w_o);
  localparam int L = W * 2;
  logic [L-1:0] tmp;
  assign tmp = {in_i, in_i};
  assign out_o = 32'(tmp);
  assign w_o = W;
endmodule
module top (input p_pkg::kd_t [1:0] v, output logic [31:0] o, w);
  ext2 #(.W($bits(v[0].data))) u (.in_i('0), .out_o(o), .w_o(w));
endmodule
