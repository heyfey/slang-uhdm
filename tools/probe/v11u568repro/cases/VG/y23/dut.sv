package pk;
  parameter logic [3:0] K = 4'hA;
endpackage
module dut (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & pk::K;
  end
endmodule
