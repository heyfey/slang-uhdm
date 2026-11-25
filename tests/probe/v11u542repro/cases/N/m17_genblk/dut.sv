module dut #(parameter int W = 3) (input logic [5:0] s, output logic [5:0] w);
  if (W > 1) begin : g
    logic [3:-2] r;
    assign r = s;
    assign w = r;
  end
endmodule
