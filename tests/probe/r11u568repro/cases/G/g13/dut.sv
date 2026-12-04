module dut (input logic [3:0] m [2], output logic [3:0] o [2]);
  localparam bit EnMask = 1'b1;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & {4{EnMask}};
  end
endmodule
