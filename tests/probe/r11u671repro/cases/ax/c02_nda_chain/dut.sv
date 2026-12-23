module c3 (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    wire [7:0] w = a ^ 8'h1;
    assign o = w;
  end
endmodule
module c2 (input logic [7:0] a, output logic [7:0] o);
  c3 u (.a(a), .o(o));
endmodule
module c1 (input logic [7:0] a, output logic [7:0] o);
  c2 u (.a(a), .o(o));
endmodule
module dut (input logic [7:0] a, output logic [7:0] o);
  c1 u (.a(a), .o(o));
endmodule
