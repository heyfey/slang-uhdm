module top();
  localparam logic [3:0] P = {4'h1, 4'h2}[5:2];
  logic [3:0] v = P;
endmodule
