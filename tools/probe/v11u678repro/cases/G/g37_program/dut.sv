program p #(parameter A = 0, parameter B = 1)(input logic i);
  if (A) begin : ga
    logic x;
  end else begin : gb
    if (B) begin : t
      logic y;
    end
    logic z;
  end
endprogram
module top(input logic i);
  p u(.i(i));
endmodule
