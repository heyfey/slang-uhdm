typedef logic [5:0] u_t;
module leaf (input logic [3:0] a, output logic [3:0] b);
  if ($bits(u_t) == 6) begin : g
    assign b = a;
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
