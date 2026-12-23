module m #(parameter A = 0, parameter B = 1)(input logic v);
  if (A) begin : ga
    logic x;
  end else begin : gb
    if (B) begin : t
      logic y;
    end
    logic z;
    assign z = v;
  end
endmodule
module top(input logic i);
  m u0(.v(i));
endmodule
