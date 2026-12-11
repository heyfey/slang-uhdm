module core (output logic [7:0] o);
  localparam logic [8-1:0] A [2] = '{8'h01, 8'h82};
  localparam logic [8-1:0] RC [2] = A;
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
