module top(output logic [7:0] o);
  logic [7:0] m [0:1];
  logic [7:0] n [0:1];
  assign m = '{default: 8'h24};
  assign n = '{default: 8'h24};
  assign o = m[0] ^ n[1];
endmodule
