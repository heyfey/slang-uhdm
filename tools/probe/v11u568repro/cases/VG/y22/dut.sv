module dut #(parameter logic [3:0] K = 4'hA, parameter bit EN = 1'b1) (input logic [3:0] m [2], output logic [3:0] o [2]);
  if (EN) begin : en
    for (genvar i = 0; i < 2; i++) begin : g
      assign o[i] = m[i] & K;
    end
  end
endmodule
