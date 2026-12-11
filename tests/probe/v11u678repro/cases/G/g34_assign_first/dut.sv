module m #(parameter A = 0, parameter B = 1)(input logic i, output logic o);
  if (A) begin : ga
    assign o = 1'b0;
  end else begin : gb
    logic z;
    assign z = i;
    if (B) begin : t
      assign o = z;
    end
  end
endmodule
module top(input logic i, output logic o);
  m u(.i(i), .o(o));
endmodule
