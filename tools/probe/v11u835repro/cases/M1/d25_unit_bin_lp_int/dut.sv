parameter logic [3:0] P = 4'b1x10;
module top(output logic [15:0] o);
  localparam int L = P;
  assign o = L;
endmodule
