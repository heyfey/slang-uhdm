module dut(input logic clk, a, output logic y);
  always_ff @(posedge clk) (* ff *) begin : seq
    y <= a;
  end
  initial (* nf *) fork : pf
    #1;
  join
endmodule
