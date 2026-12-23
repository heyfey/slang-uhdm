module child(input logic [3:0] a, output logic [3:0] o);
  assign o = a;
endmodule
module dut(input logic [15:0] a, output logic [3:0] o);
  localparam int K = 2;
  if (K > 1) begin : g
    child c(.a(a[(K-1)*4 +: 4]), .o(o));
  end
endmodule
