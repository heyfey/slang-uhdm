module top(output logic o);
  parameter P = 'h3;
  localparam A = P;
  localparam B = A;
  logic [B:0] v;
  assign o = v[0];
endmodule
