module m #(parameter A = 0, parameter B = 1)(input logic i, output logic o);
  if (A) begin : ga
    assign o = 1'b0;
  end else begin : gb
    if (B) begin : t
      assign o = i;
    end else begin : f
      assign o = ~i;
    end
    wire z;
    assign z = i;
  end
endmodule
module top(input logic i, output logic [1:0] o);
  m u0(.i(i), .o(o[0]));
  m #(.B(0)) u1(.i(i), .o(o[1]));
endmodule
