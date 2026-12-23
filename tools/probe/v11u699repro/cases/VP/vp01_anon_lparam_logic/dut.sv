module top (input logic [3:0] d, output logic [3:0] q);
  localparam struct { logic [3:0] slot[2]; logic v; } P = '{slot: '{4'h1, 4'h2}, v: 1'b1};
  assign q = d ^ P.slot[1];
endmodule
