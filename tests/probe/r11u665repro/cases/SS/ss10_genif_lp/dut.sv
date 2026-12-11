module dut #(parameter bit EN = 1) (input logic [23:0] a, output logic [23:0] o);
  if (EN) begin : g
    localparam int W = 6;
    assign o = {<<W{a}};
  end else begin : h
    assign o = a;
  end
endmodule
