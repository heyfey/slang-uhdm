localparam D = 6;
module dut(output [5:0] o);
  if (1) begin : g
    logic [D-1:0] r;
    assign r = 6'd1;
    assign o = r;
  end
endmodule
