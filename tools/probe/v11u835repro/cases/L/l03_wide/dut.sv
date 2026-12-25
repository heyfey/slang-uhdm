parameter logic [7:0] P = 8'hA5;
module top(output logic [15:0] o);
  localparam logic [15:0] L = P;
  assign o = L;
endmodule
