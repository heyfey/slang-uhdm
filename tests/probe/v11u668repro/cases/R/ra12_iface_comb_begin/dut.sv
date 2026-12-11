interface ifc(input logic d);
  logic q;
  generate
    always_comb begin q = d; end
  endgenerate
endinterface
module top(input logic d, output logic q);
  ifc u(.d(d));
  assign q = u.q;
endmodule
