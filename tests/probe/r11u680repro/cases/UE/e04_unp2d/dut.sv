module core #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [W-1:0] RC [2][1] = '{'{8'h01}, '{8'h82}};
  assign o = RC[1][0];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
