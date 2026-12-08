module leaf(input logic [7:0] i);
endmodule
module dut(output logic [7:0] o);
  if (1) begin : gb
    wire [7:0] q;
    assign q = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
    leaf u_l(.i(q));
  end
endmodule
