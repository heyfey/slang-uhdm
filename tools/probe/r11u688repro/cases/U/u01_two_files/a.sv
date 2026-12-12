typedef enum logic [1:0] {e_wr, e_rd, e_unc} op_e;
module a (input logic [1:0] x, output logic [1:0] y);
  assign y = x;
endmodule
