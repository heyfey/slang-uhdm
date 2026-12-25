parameter logic [3:0] P = 4'b1010;
module top(output logic [15:0] o);
  localparam logic [1:0] L = P;
  assign o = L;
endmodule
