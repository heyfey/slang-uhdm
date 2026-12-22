// pass 784 grid Q: n01 with the net declared in a generate-for of three iterations
module dut (input logic [3:0] a [5], output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    wire [7:0] w = $high(a);
    assign o[i] = w;
  end
endmodule
