module m #(parameter A = 0, parameter K = 1)(input logic i, output logic o);
  if (A) begin : ga
    assign o = 1'b0;
  end else begin : gb
    case (K)
      1: begin : one
        assign o = i;
      end
      default: begin : d
        assign o = ~i;
      end
    endcase
    logic z;
    assign z = i;
  end
endmodule
module top(input logic i, output logic o);
  m u(.i(i), .o(o));
endmodule
