package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
module top(input logic [7:0] a, output logic o);
  import pk::*;
  logic p;
  assign p = (a ==? U);
  logic q;
  always_comb begin
    casez (a)
      V: q = 1'b1;
      default: q = 1'b0;
    endcase
  end
  assign o = p ^ q;
endmodule
