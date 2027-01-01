module top(output logic o);
  parameter P = 'h1f;
  localparam RD = P;
  logic [RD:0] v;
  assign o = v[0];
endmodule
