interface ifc #(parameter A = 0, parameter B = 1);
  logic v;
  if (A) begin : ga
    logic x;
  end else begin : gb
    if (B) begin : t
      logic y;
    end else begin : f
      logic w;
    end
    logic z;
  end
endinterface
module top(input logic i);
  ifc u0();
  ifc #(.B(0)) u1();
  assign u0.v = i;
  assign u1.v = i;
endmodule
