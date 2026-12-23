module top #(parameter int R = 3) (input logic [3:0] a, output logic [3:0] o);
  if (1) begin : g
    logic [3:0] m [R:0];
    assign m[0] = a;
    assign o = m[0];
  end
endmodule
