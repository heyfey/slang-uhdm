module top(output logic [15:0] o);
  localparam logic [7:0] A = '0;
  localparam logic [15:0] S = {A, 8'h1};
  assign o = S;
endmodule
