module top #(parameter logic [7:0] P = 8'h5a) (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    assign o = a & P;
  end
endmodule
