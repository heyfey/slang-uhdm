module top #(parameter bit C = 1'b0) (input logic tw, input logic [1:0] ta, output logic o);
  localparam bit P = 1'b1;
  if (1) begin : g_b
    logic u;
    assign u = tw & P;
    assign o = u;
  end
endmodule
