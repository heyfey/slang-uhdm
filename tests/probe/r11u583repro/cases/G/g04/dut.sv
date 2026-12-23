package p;
  typedef enum logic [6:0] {E = 7'h73} e_t;
  parameter logic [31:0] K = 32'h70 | 32'h3;
endpackage
module top import p::*; (input logic [31:0] i, output logic o);
  always_comb begin
    o = 1'b0;
    unique case (i)
      K: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
