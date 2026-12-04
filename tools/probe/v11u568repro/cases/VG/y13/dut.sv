module dut #(parameter logic [3:0] K = 4'hA) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 0) begin : t
      assign o[i] = m[i] & K;
    end else begin : e
      assign o[i] = m[i] | K;
    end
  end
endmodule
