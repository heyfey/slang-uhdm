module top(output logic [31:0] o);
  localparam int P = $size(bit [3:0]);
  assign o = P;
endmodule
