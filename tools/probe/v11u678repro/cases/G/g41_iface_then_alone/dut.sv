interface ifc #(parameter A = 0, parameter B = 1);
  logic v;
  if (A) begin : ga
    logic x;
  end else begin : gb
    if (B) begin : t
      logic y;
    end
    logic z;
    assign z = v;
  end
endinterface
module top(input logic i);
  ifc u0();
  assign u0.v = i;
endmodule
