module dut #(parameter logic [7:0] P = 8'h3C, parameter logic [7:0] Q = 8'hA5) (input logic [7:0] n, m, output logic [3:0] o);
  if (1) begin : g
    assign o = P[3:0] & Q[3:0];
  end
endmodule
