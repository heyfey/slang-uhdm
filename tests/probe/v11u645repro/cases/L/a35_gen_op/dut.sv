module top(input logic [3:0] b, output logic [3:0] o);
  let A = 1;
  if (1) begin : g
    assign o = b + A;
  end
endmodule
