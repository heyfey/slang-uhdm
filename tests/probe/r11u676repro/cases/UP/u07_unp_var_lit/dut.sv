module core (output logic [7:0] o);
  logic [8-1:0] RC [2];
  assign RC[1] = 8'h82;
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
