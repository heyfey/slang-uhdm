module sub #(parameter bit EnMask = 1'b0) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & {4{EnMask}};
  end
endmodule
module dut (input logic [3:0] m [2], output logic [3:0] o [2]);
  sub #(.EnMask(1'b1)) u (.m, .o);
endmodule
