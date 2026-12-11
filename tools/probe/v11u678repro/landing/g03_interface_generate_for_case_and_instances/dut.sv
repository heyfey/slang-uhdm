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
module leaf(input logic i, output logic o);
  assign o = i;
endmodule
module top #(parameter K = 1)(input logic i, output logic [1:0] o, output logic w);
  ifc u0();
  ifc #(.B(0)) u1();
  assign u0.v = i;
  assign u1.v = i;
  for (genvar n = 0; n < 2; n++) begin : gl
    if (n == 2) begin : never
      assign o[n] = 1'b0;
    end else begin : other
      if (K) begin : t
        leaf l(.i(i), .o(o[n]));
      end
      wire s;
      assign s = i;
    end
  end
  if (K == 0) begin : c0
    assign w = 1'b0;
  end else begin : c1
    case (K)
      1: begin : one
        assign w = i;
      end
      default: begin : dflt
        assign w = ~i;
      end
    endcase
    wire after;
    assign after = w;
  end
endmodule
