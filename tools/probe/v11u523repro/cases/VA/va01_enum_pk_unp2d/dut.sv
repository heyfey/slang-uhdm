typedef enum logic [1:0] { R0 = 2'd1, R1 = 2'd2, R2 = 2'd3 } st_e;
module top(input logic [1:0] s, output logic [7:0] o);
  st_e [1:0] m [2][2];
  assign m[0][0] = {R0, R1};
  assign m[0][1] = {R1, R2};
  assign m[1][0] = {R2, R0};
  assign m[1][1] = s[0] ? {R0, R0} : {R2, R2};
  assign o = {m[s[1]][0], m[1][s[0]]};
endmodule
