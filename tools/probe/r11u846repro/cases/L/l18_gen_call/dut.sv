module top (input logic [7:0] b, output logic [7:0] y);
  let w(x) = x[3:0] + b[1:0];
  if (1) begin : g
    assign y = w(b);
  end
endmodule
