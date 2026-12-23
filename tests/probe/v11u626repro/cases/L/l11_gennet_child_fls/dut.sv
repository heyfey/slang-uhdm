module leaf(input logic [7:0] i);
endmodule
module dut(output logic [7:0] o);
  if (1) begin : gb
    wire [7:0] q;
    assign q = 1'b0 ? 8'd5 : 8'd6;
    leaf u_l(.i(q));
  end
endmodule
