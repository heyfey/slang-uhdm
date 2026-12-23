module sub (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] w = a ^ 8'h1;
    assign o = w;
  end
endmodule
module dut (input logic [7:0] a, output logic [7:0] o1, o2);
  sub u1 (.a(a), .o(o1));
  sub u2 (.a(a), .o(o2));
endmodule
