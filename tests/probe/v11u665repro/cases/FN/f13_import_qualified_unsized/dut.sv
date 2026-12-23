package p;
  localparam logic [7:0] Z = 'd0;
endpackage
module dut (output logic o);
  import p::*;
  reg [7:0] m [4];
  wire [7:0] w [4];
  initial foreach (m[i]) m[i] = p::Z + 'd1;
  always_comb foreach (w[j]) m[j] = w[j] | Z;
  assign o = 1'b0;
endmodule
