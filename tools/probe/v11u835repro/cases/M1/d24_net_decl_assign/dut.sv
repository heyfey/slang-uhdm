parameter logic [7:0] P = 8'hA5;
module top(output logic [15:0] o);
  wire [15:0] w = P;
  assign o = w;
endmodule
