`define BP(V) v[V]``[1]
module top(output logic y);
  logic [3:0][1:0] v;
  assign v = 8'h5a;
  assign y = `BP(2) | 1'b0;
endmodule
