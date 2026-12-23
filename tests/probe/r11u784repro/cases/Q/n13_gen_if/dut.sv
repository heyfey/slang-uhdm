// pass 784 grid Q: n01 with the net declared in a generate-if
module dut (input logic [3:0] a [5], output logic [7:0] o);
  if (1) begin : g
    wire [7:0] w = $high(a);
    assign o = w;
  end
endmodule
