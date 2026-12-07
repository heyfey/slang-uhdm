interface bi;
  logic [3:0] v;
endinterface
module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  bi b[2]();
  assign b[0].v = x;
  assign b[1].v = ~x;
  for (genvar j = 0; j < 1; j++) begin : h
    assign y = ~b[K].v;
  end
endmodule
