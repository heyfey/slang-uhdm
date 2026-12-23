module m #(parameter A = 0, parameter B = 1, parameter C = 0)(input logic i, output logic o);
  if (A) begin : ga
    assign o = 1'b0;
  end else begin : gb
    if (B) begin : t
      if (C) begin : tc
        assign o = i;
      end else begin : te
        assign o = ~i;
      end
    end
    logic z;
    assign z = i;
  end
endmodule
module top(input logic i, output logic o);
  m u(.i(i), .o(o));
endmodule
