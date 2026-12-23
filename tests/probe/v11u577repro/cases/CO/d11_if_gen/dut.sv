module dut #(parameter bit E = 1) (input logic [15:0] x, input logic [1:0] k, output logic [3:0] y [2]);
  if (E) begin : g
    assign y[1] = 4'(x[k*4 +: 4]);
    assign y[0] = '0;
  end
endmodule
