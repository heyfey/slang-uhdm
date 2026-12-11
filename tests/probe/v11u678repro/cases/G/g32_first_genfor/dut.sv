module m #(parameter A = 0)(input logic i, output logic [1:0] o);
  if (A) begin : ga
    assign o = 2'b0;
  end else begin : gb
    for (genvar k = 0; k < 2; k++) begin : f
      assign o[k] = i;
    end
    logic z;
    assign z = i;
  end
endmodule
module top(input logic i, output logic [1:0] o);
  m u(.i(i), .o(o));
endmodule
