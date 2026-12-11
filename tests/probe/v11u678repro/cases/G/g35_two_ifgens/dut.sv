module m #(parameter A = 0, parameter B = 1, parameter C = 1)(input logic i, output logic [1:0] o);
  if (A) begin : ga
    assign o = 2'b0;
  end else begin : gb
    if (B) begin : t1
      assign o[0] = i;
    end
    if (C) begin : t2
      assign o[1] = ~i;
    end
  end
endmodule
module top(input logic i, output logic [1:0] o);
  m u(.i(i), .o(o));
endmodule
