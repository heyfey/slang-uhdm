module top(output logic [31:0] o);
  localparam int P = $size(logic [3:0]) + $size(bit [1:0]);
  assign o = P;
endmodule
