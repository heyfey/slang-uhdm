module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    task automatic t(input logic [7:0] x, output logic [7:0] y);
      y = x + 1;
    endtask
    always_comb t(a, o);
  end
endmodule
