module top #(parameter logic [3:0] P = 4'h5) (input logic tw, input logic [1:0] ta, output logic o);
  localparam int unsigned L = 0;
  logic w;
  assign w = tw;

  if (1) begin : g_b
    logic u;
    assign u = w & (|P);
    assign o = u;
  end
endmodule
