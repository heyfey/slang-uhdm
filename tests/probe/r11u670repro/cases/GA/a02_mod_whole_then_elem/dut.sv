module top (input logic [5:0] x, output logic [5:0] o);
  logic [5:0] acc [8];
  always_comb begin
    acc = '{default: '0};
    acc[7] = x;
  end
  assign o = acc[7];
endmodule
